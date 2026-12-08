#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
aws_region="${AWS_REGION:-}"
kubernetes_version="${KUBERNETES_VERSION:-1.37}"
arch="${ARCH:-x86_64}"
eks_ami_ref="${AMAZON_EKS_AMI_REF:-v20261119}"
build_instance_type="${BUILD_INSTANCE_TYPE:-}"
subnet_id="${BUILD_SUBNET_ID:-}"
source_cidr="${BUILD_SOURCE_CIDR:-}"
ami_version="${AMI_VERSION:-$(date -u +%Y%m%d)}"

if [[ -z "${aws_region}" ]]; then
  echo "ERROR: set AWS_REGION" >&2
  exit 2
fi

case "${kubernetes_version}" in
  1.36|1.37) ;;
  *) echo "ERROR: supported Kubernetes versions are 1.36 and 1.37" >&2; exit 2 ;;
esac

case "${arch}" in
  x86_64)
    build_instance_type="${build_instance_type:-m8i.4xlarge}"
    ;;
  arm64)
    build_instance_type="${build_instance_type:-m8g.4xlarge}"
    ;;
  *) echo "ERROR: ARCH must be x86_64 or arm64" >&2; exit 2 ;;
esac

for tool in git make packer jq aws curl; do
  if ! command -v "${tool}" >/dev/null 2>&1; then
    echo "ERROR: required command not found: ${tool}" >&2
    exit 2
  fi
done

if [[ -z "${source_cidr}" ]]; then
  public_ip="$(curl --fail --silent --show-error https://checkip.amazonaws.com | tr -d '\r\n')"
  source_cidr="${public_ip}/32"
fi
if [[ ! "${source_cidr}" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}/32$ ]]; then
  echo "ERROR: BUILD_SOURCE_CIDR must be a single IPv4 /32 address" >&2
  exit 2
fi

if [[ "${arch}" == "arm64" && ! "${build_instance_type}" =~ ^[[:alpha:]][0-9]+g\. ]]; then
  echo "ERROR: arm64 builds require a Graviton build instance type" >&2
  exit 2
fi
if [[ "${arch}" == "x86_64" && "${build_instance_type}" =~ ^[[:alpha:]][0-9]+g\. ]]; then
  echo "ERROR: x86_64 builds cannot use a Graviton build instance type" >&2
  exit 2
fi

build_dir="$(mktemp -d "${TMPDIR:-/tmp}/nitro-sandbox-ami.XXXXXX")"
cleanup() {
  rm -rf "${build_dir}"
}
trap cleanup EXIT

echo "Fetching awslabs/amazon-eks-ami at ${eks_ami_ref}"
git clone --depth 1 --branch "${eks_ami_ref}" \
  https://github.com/awslabs/amazon-eks-ami.git "${build_dir}/amazon-eks-ami"

source_sha="$(git -C "${build_dir}/amazon-eks-ami" rev-parse HEAD)"

echo "Building AL2023 Nitro Sandbox AMI in ${aws_region} for EKS ${kubernetes_version} (${arch})"
make_args=(
  "k8s=${kubernetes_version}"
  os_distro=al2023
  enable_pod_isolation=true
  "aws_region=${aws_region}"
  "arch=${arch}"
  "instance_type=${build_instance_type}"
  AMI_VARIANT=roslaan001-eks-nitro-sandbox
  pod_isolation_firecracker_version=v1.18.0
  "AMI_VERSION=${ami_version}"
  "temporary_security_group_source_cidrs=${source_cidr}"
)
if [[ -n "${subnet_id}" ]]; then
  make_args+=("subnet_id=${subnet_id}" associate_public_ip_address=true)
fi

make -C "${build_dir}/amazon-eks-ami" "${make_args[@]}"

manifest="${build_dir}/amazon-eks-ami/manifest.json"
ami_id="$(jq -er '.builds | map(.artifact_id | split(":")[-1]) | last' "${manifest}")"
ami_name="$(aws ec2 describe-images --region "${aws_region}" --image-ids "${ami_id}" \
  --query 'Images[0].Name' --output text)"
ami_encrypted="$(aws ec2 describe-images --region "${aws_region}" --image-ids "${ami_id}" \
  --query 'Images[0].BlockDeviceMappings[0].Ebs.Encrypted' --output text)"
source_ami_id="$(jq -er '.builds | last | .custom_data.source_ami_id' "${manifest}")"
if [[ "${ami_encrypted}" != "False" ]]; then
  echo "ERROR: AMI snapshots must be unencrypted for public sharing; got ${ami_encrypted}" >&2
  exit 1
fi

release_manifest="${repo_root}/releases/${aws_region}-${kubernetes_version}-${arch}-${ami_version}.json"
mkdir -p "$(dirname "${release_manifest}")"
jq -n \
  --arg region "${aws_region}" \
  --arg kubernetes_version "${kubernetes_version}" \
  --arg architecture "${arch}" \
  --arg ami_id "${ami_id}" \
  --arg ami_name "${ami_name}" \
  --arg source_ami_id "${source_ami_id}" \
  --arg source_ref "${eks_ami_ref}" \
  --arg source_commit "${source_sha}" \
  --arg built_at "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  '{region:$region,kubernetes_version:$kubernetes_version,architecture:$architecture,ami_id:$ami_id,ami_name:$ami_name,public:false,encrypted:false,source_ami_id:$source_ami_id,amazon_eks_ami_ref:$source_ref,amazon_eks_ami_commit:$source_commit,firecracker_version:"v1.18.0",built_at:$built_at}' \
  > "${release_manifest}"

echo "AMI_ID=${ami_id}"
echo "AMI_NAME=${ami_name}"
echo "MANIFEST=${release_manifest}"
