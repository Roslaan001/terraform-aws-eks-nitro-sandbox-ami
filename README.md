# EKS Nitro Sandbox AMI

Published Amazon Linux 2023 node AMIs for AWS Nitro Sandboxes on standard EKS clusters. **You do not need to build the AMI or run this repository's scripts to use a published image.** The builder follows the AWS-maintained [`amazon-eks-ami`](https://github.com/awslabs/amazon-eks-ami) Packer flow and pins its release. It supports x86_64 and Graviton (arm64), for EKS Kubernetes 1.36 and 1.37.

EKS Auto Mode already includes Nitro Sandbox support. Use a published image for managed or self-managed node groups outside Auto Mode. The AMI can be used by either node group type, provided the node launch configuration enables Nitro Enclaves and uses an enclave-capable instance type.

## Use a published AMI

For EKS Kubernetes `1.37`, x86_64, in `eu-west-2`, use AMI ID **`ami-06ae392d268946961`**. The release manifest is [`releases/eu-west-2-1.37-x86_64-20261208.json`](releases/eu-west-2-1.37-x86_64-20261208.json). Select the AMI in your launch template and use that launch template for your EKS node group. Configure the launch template to enable Nitro Enclaves, choose a supported instance type, and provide the AL2023 `nodeadm` `NodeConfig` for your cluster and node IAM role. No AMI build command is needed.

AMI IDs are regional. This published image is available in `eu-west-2`; users in another Region need an image copy in that Region. The publisher can provide additional regional copies and list each ID in the release manifests.

## What is published

The AMI stays in Amazon EC2; a GitHub repository cannot contain or transfer an AMI image. This repository contains the reproducible builder and its release manifests, which map AWS Region, architecture, Kubernetes version, and build metadata to the AMI ID. A public AMI is shared through EC2 launch permissions, then its ID and build manifest are committed here and attached to a GitHub release.

The GitHub Actions workflow defaults to a public release, matching this project’s purpose. Turn off `publish_public` for a private build. Public sharing makes the image launchable by any AWS account. When the regional AMI sharing block is enabled, the workflow temporarily disables it for that Region, shares this AMI, and restores the prior setting. AWS keeps this AMI public after the block is restored. Do not put secrets, customer data, or account-specific configuration into a public AMI.

## For maintainers: build locally

This section is only for people maintaining the image or creating a new Kubernetes version, architecture, or Region. Consumers of the published AMI can skip it.

Prerequisites: AWS credentials with permissions to launch and terminate a temporary EC2 build instance and create/register an AMI and snapshots, Packer, `make`, `git`, `jq`, `curl`, and an enclave-capable build instance type. The builder creates billable temporary EC2 and EBS resources. It limits the temporary SSH rule to the build host’s public IPv4 `/32`. If the Region has no default VPC, set `BUILD_SUBNET_ID` to a public subnet in a VPC with an internet gateway route; Packer connects to the temporary builder over SSH from the machine running Packer.

```sh
export AWS_REGION=eu-west-2
export KUBERNETES_VERSION=1.37
export ARCH=x86_64                 # or arm64
export BUILD_INSTANCE_TYPE=m8i.4xlarge # or m8g.4xlarge for arm64
export AMAZON_EKS_AMI_REF=v20261119
export BUILD_SUBNET_ID=subnet-...  # required in Regions without a default VPC

./scripts/build-ami.sh
```

The script checks out the pinned AWS EKS AMI build source, enables its pod-isolation provisioner, and writes a JSON manifest under `releases/`. It prefixes the AMI with `roslaan001-eks-nitro-sandbox`; AWS reserves names beginning with `amazon-` for its own images. The default build creates an unencrypted AMI, which is required for public sharing. Keep the AMI private if your organization requires encrypted snapshots.

The generated AMI includes the Nitro Sandbox runtime, matching AWS guest artifacts, Firecracker, the required AL2023 kernel, boot memory reservation, containerd handlers, CRI proxy, and Nitro Sandbox node label. Kubernetes `RuntimeClass` objects are cluster resources and are installed separately by the cluster setup.

## For maintainers: GitHub Actions build and release

Run **Build Nitro Sandbox AMI** from Actions. Configure the repository with an AWS IAM role that trusts GitHub OIDC and grants only the EC2, SSM, and related permissions needed by the pinned AWS Packer build. Supply that role ARN and a public build subnet ID as workflow inputs. The workflow stores the AMI manifest in `releases/`, commits the manifest, and attaches it to a GitHub release.

The workflow role also needs `ec2:DisableImageBlockPublicAccess` and `ec2:EnableImageBlockPublicAccess` if the Region’s AMI sharing block is enabled. The workflow restores the original block state after sharing.

The workflow does not run on pushes. Build AMIs in each target Region; AMI IDs are regional. Cross-region copies are a separate operation and should be recorded as separate manifest entries.

## EKS node group setup

Set the published AMI ID in a launch template. Enable Nitro Enclaves on the launch template (`EnclaveOptions.Enabled = true`) and choose an instance type that supports Nitro Enclaves. For AL2023 custom AMIs, supply the required `nodeadm` `NodeConfig` for the cluster and node IAM role. Managed node groups using a custom AMI must reference a launch template; self-managed groups use the same AMI and launch settings.

The AMI alone does not create the EKS cluster, install `RuntimeClass` objects, or make pods sandboxed. Follow the AWS [Nitro Sandbox AMI guide](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-ami-create-update.html) and [isolated workload setup](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-isolated-setup.html).

## AWS Marketplace

The EC2 public AMI is available directly by AMI ID. An AWS Marketplace listing is a separate product submission: the publisher must enroll as a Marketplace seller, complete banking and tax details (and applicable identity verification), provide listing and usage materials, run the AMI policy scan, and submit the product for AWS review. AWS requires no critical or high-severity unpatched vulnerabilities or malware in Marketplace AMIs. See the current [seller registration](https://docs.aws.amazon.com/marketplace/latest/userguide/seller-account-registering.html), [AMI requirements](https://docs.aws.amazon.com/marketplace/latest/userguide/product-and-ami-policies.html), and [publishing steps](https://docs.aws.amazon.com/marketplace/latest/userguide/ami-single-ami-products.html).

## Updating

Update `AMAZON_EKS_AMI_REF` only after reviewing the upstream EKS AMI release and Nitro Sandbox component changes. Rebuild for each supported Kubernetes version, architecture, and Region. When guest artifacts change, regenerate confidential workload Cedar policy measurements and update KMS conditions before rolling out the new image.

## References

- [AWS: Create and update a Nitro Sandbox AMI](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-ami-create-update.html)
- [AWS-maintained Amazon EKS AMI build specification](https://github.com/awslabs/amazon-eks-ami)
- [AWS: Nitro Sandboxes on managed and self-managed node groups](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-isolated-setup.html)
