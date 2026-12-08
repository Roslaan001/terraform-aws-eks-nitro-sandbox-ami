# EKS Nitro Sandbox AMI

Published Amazon Linux 2023 node AMIs for AWS Nitro Sandboxes on standard EKS clusters. **You do not need to build the AMI or run this repository's scripts to use a published image.** The builder follows the AWS-maintained [`amazon-eks-ami`](https://github.com/awslabs/amazon-eks-ami) Packer flow and pins its release. It supports x86_64 and Graviton (arm64), for EKS Kubernetes 1.36 and 1.37.

EKS Auto Mode already includes Nitro Sandbox support. Use a published image for managed or self-managed node groups outside Auto Mode. The AMI can be used by either node group type, provided the node launch configuration enables Nitro Enclaves and uses an enclave-capable instance type.

## Use a published AMI

For EKS Kubernetes `1.37`, x86_64, select the AMI ID for your AWS Region. The image is public in 33 of the 34 enabled commercial AWS Regions. `me-south-1` is account-enabled, but its EC2 endpoint has not become reachable yet; that regional AMI will be added when EC2 is ready.

| AWS Region | EKS 1.37 x86_64 AMI |
| --- | --- |
| `af-south-1` | [`ami-0b528f5a31d27899c`](releases/af-south-1-1.37-x86_64-20261208.json) |
| `ap-east-1` | [`ami-03755f158b6af5a3e`](releases/ap-east-1-1.37-x86_64-20261208.json) |
| `ap-east-2` | [`ami-0f0d127339728e568`](releases/ap-east-2-1.37-x86_64-20261208.json) |
| `ap-northeast-1` | [`ami-03cd22ae324e0d770`](releases/ap-northeast-1-1.37-x86_64-20261208.json) |
| `ap-northeast-2` | [`ami-0f766a304fa4acd16`](releases/ap-northeast-2-1.37-x86_64-20261208.json) |
| `ap-northeast-3` | [`ami-075dca8945bf4d7c3`](releases/ap-northeast-3-1.37-x86_64-20261208.json) |
| `ap-south-1` | [`ami-02e044fe5feaf43ff`](releases/ap-south-1-1.37-x86_64-20261208.json) |
| `ap-south-2` | [`ami-0bfe36a60c929fbc1`](releases/ap-south-2-1.37-x86_64-20261208.json) |
| `ap-southeast-1` | [`ami-01b5ed69f70376e39`](releases/ap-southeast-1-1.37-x86_64-20261208.json) |
| `ap-southeast-2` | [`ami-01b2c2d953f4af045`](releases/ap-southeast-2-1.37-x86_64-20261208.json) |
| `ap-southeast-3` | [`ami-077191e1d78e7fb6a`](releases/ap-southeast-3-1.37-x86_64-20261208.json) |
| `ap-southeast-4` | [`ami-004288c10fd7ab100`](releases/ap-southeast-4-1.37-x86_64-20261208.json) |
| `ap-southeast-5` | [`ami-050d6d583ed539ce8`](releases/ap-southeast-5-1.37-x86_64-20261208.json) |
| `ap-southeast-6` | [`ami-0282a45bd9974829c`](releases/ap-southeast-6-1.37-x86_64-20261208.json) |
| `ap-southeast-7` | [`ami-01a58f3213617f9ab`](releases/ap-southeast-7-1.37-x86_64-20261208.json) |
| `ca-central-1` | [`ami-00b456346753b52ec`](releases/ca-central-1-1.37-x86_64-20261208.json) |
| `ca-west-1` | [`ami-020c8b71074f1b72e`](releases/ca-west-1-1.37-x86_64-20261208.json) |
| `eu-central-1` | [`ami-0aa6be034a73d7e7e`](releases/eu-central-1-1.37-x86_64-20261208.json) |
| `eu-central-2` | [`ami-04f0b57d870b4fbaf`](releases/eu-central-2-1.37-x86_64-20261208.json) |
| `eu-north-1` | [`ami-0eb4eac855dc48f5b`](releases/eu-north-1-1.37-x86_64-20261208.json) |
| `eu-south-1` | [`ami-09be23a69d8bc7a79`](releases/eu-south-1-1.37-x86_64-20261208.json) |
| `eu-south-2` | [`ami-09bca2fc38b4ec1d1`](releases/eu-south-2-1.37-x86_64-20261208.json) |
| `eu-west-1` | [`ami-0aadcefc23b982370`](releases/eu-west-1-1.37-x86_64-20261208.json) |
| `eu-west-2` | [`ami-06ae392d268946961`](releases/eu-west-2-1.37-x86_64-20261208.json) |
| `eu-west-3` | [`ami-01afa128328e4b2c1`](releases/eu-west-3-1.37-x86_64-20261208.json) |
| `il-central-1` | [`ami-055000505217246c1`](releases/il-central-1-1.37-x86_64-20261208.json) |
| `me-central-1` | [`ami-098e647be89f5539a`](releases/me-central-1-1.37-x86_64-20261208.json) |
| `mx-central-1` | [`ami-0feaae368ddf09a45`](releases/mx-central-1-1.37-x86_64-20261208.json) |
| `sa-east-1` | [`ami-0be5b4c6ce9a38cc7`](releases/sa-east-1-1.37-x86_64-20261208.json) |
| `us-east-1` | [`ami-0aca5564570afcb01`](releases/us-east-1-1.37-x86_64-20261208.json) |
| `us-east-2` | [`ami-0c914ca35716de8e5`](releases/us-east-2-1.37-x86_64-20261208.json) |
| `us-west-1` | [`ami-09810b90b467c7d3b`](releases/us-west-1-1.37-x86_64-20261208.json) |
| `us-west-2` | [`ami-0c2cbd149b906d301`](releases/us-west-2-1.37-x86_64-20261208.json) |

Use your Region's AMI in an EKS launch template, enable Nitro Enclaves, choose a supported instance type, and provide the AL2023 `nodeadm` `NodeConfig` for your cluster and node IAM role. No AMI build or copy command is needed. If a Region isn't listed, it isn't published there yet. Each linked manifest contains the AMI metadata for that Region.

### Console and node-group steps

1. In the EC2 console, switch to the same Region as your EKS cluster. Open **AMIs** or the launch wizard's **Community AMIs** list and search for the AMI ID in the table above. The image will not appear in other Regions.
2. Create an EC2 launch template using that AMI. In **Advanced details**, enable **Nitro Enclave**; choose an enclave-capable instance type and configure the security group, instance profile, and storage.
3. For an EKS managed node group, select the launch template when creating the node group. For a self-managed node group, use the same launch template in its Auto Scaling group. Use the AMI's matching Kubernetes version and architecture.
4. Supply the AL2023 `nodeadm` `NodeConfig` as multipart user data. It must include the cluster name, API endpoint, certificate authority data, and service CIDR. Attach the normal EKS node IAM role and required cluster access entry or `aws-auth` mapping.
5. Once nodes join, install the cluster-level `RuntimeClass` resources and schedule an isolated workload according to AWS's setup guide.

AWS's [isolated workload setup](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-isolated-setup.html) has the current `NodeConfig`, RuntimeClass, and workload examples. These launch steps apply to managed and self-managed node groups; EKS Auto Mode already supplies its own Nitro Sandbox support.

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

Run **Build Nitro Sandbox AMI** from Actions. Configure the repository with an AWS IAM role that trusts GitHub OIDC and grants the EC2, SSM, and related permissions needed by the pinned AWS Packer build and regional publishing. Supply that role ARN and a public build subnet ID as workflow inputs. The workflow stores regional AMI manifests in `releases/`, commits them, and attaches them to a GitHub release.

The workflow role needs `ec2:CopyImage`, `ec2:DescribeRegions`, `ec2:DescribeImages`, `ec2:ModifyImageAttribute`, `ec2:GetImageBlockPublicAccessState`, and the AMI block disable/enable actions in each target Region. If a Region's AMI sharing block is enabled, the workflow temporarily disables it to publish that Region's AMI and restores the original state immediately afterward.

The workflow does not run on pushes. It builds one source AMI, copies it to each requested target Region (`all-enabled` by default), publishes the regional images, and writes one manifest per Region. The publisher account must have those Regions enabled. Each AMI ID is regional.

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
