# EKS Nitro Sandbox AMI

Published Amazon Linux 2023 node AMIs for AWS Nitro Sandboxes on standard EKS clusters. **You do not need to build the AMI or run this repository's scripts to use a published image.** The builder follows the AWS-maintained [`amazon-eks-ami`](https://github.com/awslabs/amazon-eks-ami) Packer flow and pins its release. It supports x86_64 and Graviton (arm64), for EKS Kubernetes 1.36 and 1.37.

EKS Auto Mode already includes Nitro Sandbox support. Use a published image for managed or self-managed node groups outside Auto Mode. The AMI can be used by either node group type, provided the node launch configuration enables Nitro Enclaves and uses an enclave-capable instance type.

## One-click Launch Template (CloudFormation)

Because `EnclaveOptions.Enabled = true` and the instance type are EC2 launch-time settings (not AMI attributes), you can create a ready-to-use EKS 1.37 Launch Template with Nitro Enclaves enabled, IMDSv2 hop limit `2`, AL2023 `nodeadm` `NodeConfig` user data, and automatic 33-Region AMI lookup (`amd64` / `x86_64` or `arm64` Graviton) in one click:

[![Launch Stack](https://s3.amazonaws.com/cloudformation-examples/cloudformation-launch-stack.png)](https://console.aws.amazon.com/cloudformation/home#/stacks/quickcreate?templateURL=https://roslaan-nitro-sandbox-templates.s3.eu-west-2.amazonaws.com/eks/launch-template.yaml&stackName=eks-nitro-sandbox-launch-template)

Switch to your cluster's AWS Region in the console, pick `amd64` (`m8i.xlarge` default) or `arm64` (`m8g.xlarge` default), fill in your EKS cluster details, and click **Create stack** to attach the resulting Launch Template to a managed or self-managed node group. Template source: [`cloudformation/launch-template.yaml`](cloudformation/launch-template.yaml).

## Use a published AMI

For EKS Kubernetes `1.37` (`x86_64` and `arm64` / Graviton), select the AMI ID for your AWS Region. The image is public in 33 of the 34 enabled commercial AWS Regions. `me-south-1` is account-enabled, but its EC2 endpoint has not become reachable yet; that regional AMI will be added when EC2 is ready.

| AWS Region | EKS 1.37 x86_64 AMI | EKS 1.37 arm64 (Graviton) AMI |
| --- | --- | --- |
| `af-south-1` | [`ami-0b528f5a31d27899c`](releases/af-south-1-1.37-x86_64-20261208.json) | [`ami-0da4429c4b0529591`](releases/af-south-1-1.37-arm64-20261209.json) |
| `ap-east-1` | [`ami-03755f158b6af5a3e`](releases/ap-east-1-1.37-x86_64-20261208.json) | [`ami-0f591cc6d45832883`](releases/ap-east-1-1.37-arm64-20261209.json) |
| `ap-east-2` | [`ami-0f0d127339728e568`](releases/ap-east-2-1.37-x86_64-20261208.json) | [`ami-0386e7a1425802c8b`](releases/ap-east-2-1.37-arm64-20261209.json) |
| `ap-northeast-1` | [`ami-03cd22ae324e0d770`](releases/ap-northeast-1-1.37-x86_64-20261208.json) | [`ami-0873b164c0d39fe06`](releases/ap-northeast-1-1.37-arm64-20261209.json) |
| `ap-northeast-2` | [`ami-0f766a304fa4acd16`](releases/ap-northeast-2-1.37-x86_64-20261208.json) | [`ami-04c28d3db0e935177`](releases/ap-northeast-2-1.37-arm64-20261209.json) |
| `ap-northeast-3` | [`ami-075dca8945bf4d7c3`](releases/ap-northeast-3-1.37-x86_64-20261208.json) | [`ami-017465fdc45fd6fec`](releases/ap-northeast-3-1.37-arm64-20261209.json) |
| `ap-south-1` | [`ami-02e044fe5feaf43ff`](releases/ap-south-1-1.37-x86_64-20261208.json) | [`ami-0fab587d834f91868`](releases/ap-south-1-1.37-arm64-20261209.json) |
| `ap-south-2` | [`ami-0bfe36a60c929fbc1`](releases/ap-south-2-1.37-x86_64-20261208.json) | [`ami-0a46a3c2f3164af41`](releases/ap-south-2-1.37-arm64-20261209.json) |
| `ap-southeast-1` | [`ami-01b5ed69f70376e39`](releases/ap-southeast-1-1.37-x86_64-20261208.json) | [`ami-0e6c5e78700e475ec`](releases/ap-southeast-1-1.37-arm64-20261209.json) |
| `ap-southeast-2` | [`ami-01b2c2d953f4af045`](releases/ap-southeast-2-1.37-x86_64-20261208.json) | [`ami-070910d83d3f17b2a`](releases/ap-southeast-2-1.37-arm64-20261209.json) |
| `ap-southeast-3` | [`ami-077191e1d78e7fb6a`](releases/ap-southeast-3-1.37-x86_64-20261208.json) | [`ami-076394d83430ee5cf`](releases/ap-southeast-3-1.37-arm64-20261209.json) |
| `ap-southeast-4` | [`ami-004288c10fd7ab100`](releases/ap-southeast-4-1.37-x86_64-20261208.json) | [`ami-0d6e86f6dcdc78d7e`](releases/ap-southeast-4-1.37-arm64-20261209.json) |
| `ap-southeast-5` | [`ami-050d6d583ed539ce8`](releases/ap-southeast-5-1.37-x86_64-20261208.json) | [`ami-06fe7988fa5aff666`](releases/ap-southeast-5-1.37-arm64-20261209.json) |
| `ap-southeast-6` | [`ami-0282a45bd9974829c`](releases/ap-southeast-6-1.37-x86_64-20261208.json) | [`ami-0cf0f6eb4ed367e41`](releases/ap-southeast-6-1.37-arm64-20261209.json) |
| `ap-southeast-7` | [`ami-01a58f3213617f9ab`](releases/ap-southeast-7-1.37-x86_64-20261208.json) | [`ami-0fc082a58b1d5bebf`](releases/ap-southeast-7-1.37-arm64-20261209.json) |
| `ca-central-1` | [`ami-00b456346753b52ec`](releases/ca-central-1-1.37-x86_64-20261208.json) | [`ami-0991461afddafc844`](releases/ca-central-1-1.37-arm64-20261209.json) |
| `ca-west-1` | [`ami-020c8b71074f1b72e`](releases/ca-west-1-1.37-x86_64-20261208.json) | [`ami-0bc25180cc88f8722`](releases/ca-west-1-1.37-arm64-20261209.json) |
| `eu-central-1` | [`ami-0aa6be034a73d7e7e`](releases/eu-central-1-1.37-x86_64-20261208.json) | [`ami-0c3ee3ed0b3b0fd04`](releases/eu-central-1-1.37-arm64-20261209.json) |
| `eu-central-2` | [`ami-04f0b57d870b4fbaf`](releases/eu-central-2-1.37-x86_64-20261208.json) | [`ami-0807e88bf67ffc9fb`](releases/eu-central-2-1.37-arm64-20261209.json) |
| `eu-north-1` | [`ami-0eb4eac855dc48f5b`](releases/eu-north-1-1.37-x86_64-20261208.json) | [`ami-03c453da0c2c4a765`](releases/eu-north-1-1.37-arm64-20261209.json) |
| `eu-south-1` | [`ami-09be23a69d8bc7a79`](releases/eu-south-1-1.37-x86_64-20261208.json) | [`ami-06abd47ca8196b1c3`](releases/eu-south-1-1.37-arm64-20261209.json) |
| `eu-south-2` | [`ami-09bca2fc38b4ec1d1`](releases/eu-south-2-1.37-x86_64-20261208.json) | [`ami-045ffa4945a22f7ad`](releases/eu-south-2-1.37-arm64-20261209.json) |
| `eu-west-1` | [`ami-0aadcefc23b982370`](releases/eu-west-1-1.37-x86_64-20261208.json) | [`ami-0a984df9ebadb7610`](releases/eu-west-1-1.37-arm64-20261209.json) |
| `eu-west-2` | [`ami-06ae392d268946961`](releases/eu-west-2-1.37-x86_64-20261208.json) | [`ami-009044b7c184942f6`](releases/eu-west-2-1.37-arm64-20261209.json) |
| `eu-west-3` | [`ami-01afa128328e4b2c1`](releases/eu-west-3-1.37-x86_64-20261208.json) | [`ami-0098c786e3c978ef8`](releases/eu-west-3-1.37-arm64-20261209.json) |
| `il-central-1` | [`ami-055000505217246c1`](releases/il-central-1-1.37-x86_64-20261208.json) | [`ami-0fe90a4ef6d0d05d5`](releases/il-central-1-1.37-arm64-20261209.json) |
| `me-central-1` | [`ami-098e647be89f5539a`](releases/me-central-1-1.37-x86_64-20261208.json) | [`ami-0effeeea4a85b887a`](releases/me-central-1-1.37-arm64-20261209.json) |
| `mx-central-1` | [`ami-0feaae368ddf09a45`](releases/mx-central-1-1.37-x86_64-20261208.json) | [`ami-04a4bed808695a5a2`](releases/mx-central-1-1.37-arm64-20261209.json) |
| `sa-east-1` | [`ami-0be5b4c6ce9a38cc7`](releases/sa-east-1-1.37-x86_64-20261208.json) | [`ami-07b80b099d8fc0276`](releases/sa-east-1-1.37-arm64-20261209.json) |
| `us-east-1` | [`ami-0aca5564570afcb01`](releases/us-east-1-1.37-x86_64-20261208.json) | [`ami-00e5cc6d7f55d7f64`](releases/us-east-1-1.37-arm64-20261209.json) |
| `us-east-2` | [`ami-0c914ca35716de8e5`](releases/us-east-2-1.37-x86_64-20261208.json) | [`ami-0b0489017125e19ac`](releases/us-east-2-1.37-arm64-20261209.json) |
| `us-west-1` | [`ami-09810b90b467c7d3b`](releases/us-west-1-1.37-x86_64-20261208.json) | [`ami-016f0df8b51652cb0`](releases/us-west-1-1.37-arm64-20261209.json) |
| `us-west-2` | [`ami-0c2cbd149b906d301`](releases/us-west-2-1.37-x86_64-20261208.json) | [`ami-0e51d8f38362e21cb`](releases/us-west-2-1.37-arm64-20261209.json) |

Use your Region's AMI in an EKS launch template, enable Nitro Enclaves, choose a supported instance type, and provide the AL2023 `nodeadm` `NodeConfig` for your cluster and node IAM role. No AMI build or copy command is needed. If a Region isn't listed, it isn't published there yet. Each linked manifest contains the AMI metadata for that Region.

### Console and node-group steps

1. In the EC2 console, switch to the same Region as your EKS cluster. Open **AMIs** or the launch wizard's **Community AMIs** list and search for the AMI ID in the table above. The image will not appear in other Regions.
2. Create an EC2 launch template using that AMI. In **Advanced details**, enable **Nitro Enclave** (`EnclaveOptions.Enabled = true` in automation); choose an enclave-capable instance type and configure the security group, instance profile, and storage.
3. For an EKS managed node group, select the launch template when creating the node group. Do not pass `eks.amazonaws.com/nitro-sandbox=true` in the managed node group's `labels` — EKS rejects the reserved `eks.amazonaws.com/` prefix on `CreateNodegroup`, and this AMI sets the label automatically via `kubelet` at bootstrap. For a self-managed node group, use the same launch template in its Auto Scaling group. Use the AMI's matching Kubernetes version and architecture.
4. Supply the AL2023 `nodeadm` `NodeConfig` as multipart user data. It must include the cluster name, API endpoint, certificate authority data, and service CIDR. Attach the normal EKS node IAM role and required cluster access entry or `aws-auth` mapping.
5. Once nodes join, install the cluster-level `RuntimeClass` resources and schedule an isolated workload according to AWS's setup guide.

AWS's [isolated workload setup](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-isolated-setup.html) has the current `NodeConfig`, RuntimeClass, and workload examples. These launch steps apply to managed and self-managed node groups; EKS Auto Mode already supplies its own Nitro Sandbox support.

### With Terraform

Pin your Region's AMI ID from the table above (or look it up with `data "aws_ami"` filtering `name = "roslaan001-eks-nitro-sandbox-al2023-1.37-x86_64-*"`). Omit `ami_type`, `instance_types`, and `eks.amazonaws.com/nitro-sandbox` from `aws_eks_node_group`—the launch template supplies the image and instance type, and this AMI sets the node label automatically via `kubelet`:

```hcl
resource "aws_launch_template" "nitro" {
  name_prefix   = "eks-nitro-sandbox-"
  image_id      = "ami-06ae392d268946961" # eu-west-2 (replace for your Region)
  instance_type = "m8i.xlarge"            # enclave-capable x86_64 instance

  enclave_options {
    enabled = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  user_data = base64encode(<<-EOF
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="BOUNDARY"

--BOUNDARY
Content-Type: application/node.eks.aws

apiVersion: node.eks.aws/v1alpha1
kind: NodeConfig
spec:
  cluster:
    name: ${aws_eks_cluster.this.name}
    apiServerEndpoint: ${aws_eks_cluster.this.endpoint}
    certificateAuthority: ${aws_eks_cluster.this.certificate_authority[0].data}
    cidr: ${aws_eks_cluster.this.kubernetes_network_config[0].service_ipv4_cidr}
--BOUNDARY--
EOF
  )
}

resource "aws_eks_node_group" "nitro" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "nitro-sandbox"
  node_role_arn   = aws_iam_role.node.arn
  subnet_ids      = var.subnet_ids

  launch_template {
    id      = aws_launch_template.nitro.id
    version = aws_launch_template.nitro.latest_version
  }

  scaling_config {
    desired_size = 1
    min_size     = 1
    max_size     = 3
  }
}
```

After the node joins, apply the `isolated-sandbox` and `confidential-sandbox` `RuntimeClass` objects from AWS's [Nitro Sandbox AMI guide](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-ami-create-update.html).

### Other IaC tools and AWS SDKs

All IaC tools and AWS SDKs pass the same EC2 launch template and EKS `CreateNodegroup` parameters:

| Tool | Nitro Enclaves setting | Key notes |
| --- | --- | --- |
| **AWS CDK** | `CfnLaunchTemplate` with `launchTemplateData: { imageId, instanceType, enclaveOptions: { enabled: true }, userData }` | Attach the launch template to `Nodegroup` / `CfnNodegroup` without `amiType`, `instanceTypes`, or `eks.amazonaws.com/` labels. |
| **Pulumi** | `aws.ec2.LaunchTemplate` with `enclaveOptions: { enabled: true }` | Reference the launch template from `aws.eks.NodeGroup`; pass MIME multipart `NodeConfig` in `userData`. |
| **CloudFormation** | `AWS::EC2::LaunchTemplate` with `EnclaveOptions: { Enabled: true }` | Reference in `AWS::EKS::Nodegroup` `LaunchTemplate`; omit `AmiType`, `InstanceTypes`, and reserved `eks.amazonaws.com/` labels. |
| **AWS SDKs** (`boto3`, JS, Go) | `create_launch_template` with `EnclaveOptions={'Enabled': True}` | Pass the launch template to `eks.create_nodegroup` (`launchTemplate={...}`) and look up AMIs with `ec2.describe_images` if not pinned. |

## What is published

The AMI stays in Amazon EC2; a GitHub repository cannot contain or transfer an AMI image. This repository contains the reproducible builder and its release manifests, which map AWS Region, architecture, Kubernetes version, and build metadata to the AMI ID. A public AMI is shared through EC2 launch permissions, then its ID and build manifest are committed here and attached to a GitHub release.

The GitHub Actions workflow defaults to a public release, matching this project’s purpose. Turn off `publish_public` for a private build. Public sharing makes the image launchable by any AWS account. When the regional AMI sharing block is enabled, the workflow temporarily disables it for that Region, shares this AMI, and restores the prior setting. AWS keeps this AMI public after the block is restored. Do not put secrets, customer data, or account-specific configuration into a public AMI.

## Build your own AMI locally

This section is only for building a custom AMI (for example, a different Kubernetes version, `arm64`, a private/encrypted image, or an unlisted Region). If you are using a published AMI above, you can skip it.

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

## Build and release with GitHub Actions

To build with GitHub Actions in your own AWS account, fork this repository and run **Build Nitro Sandbox AMI** from your fork's Actions tab. Configure the repository with an AWS IAM role that trusts GitHub OIDC and grants the EC2, SSM, and related permissions needed by the pinned AWS Packer build and regional publishing. Supply that role ARN and a public build subnet ID as workflow inputs. The workflow stores regional AMI manifests in `releases/`, commits them, and attaches them to a GitHub release.

The workflow role needs `ec2:CopyImage`, `ec2:DescribeRegions`, `ec2:DescribeImages`, `ec2:ModifyImageAttribute`, `ec2:GetImageBlockPublicAccessState`, and the AMI block disable/enable actions in each target Region. If a Region's AMI sharing block is enabled, the workflow temporarily disables it to publish that Region's AMI and restores the original state immediately afterward.

The workflow does not run on pushes. It builds one source AMI, copies it to each requested target Region (`all-enabled` by default), publishes the regional images, and writes one manifest per Region. The publisher account must have those Regions enabled. Each AMI ID is regional.

## AWS Marketplace

The EC2 public AMI is available directly by AMI ID. An AWS Marketplace listing is a separate product submission: the publisher must enroll as a Marketplace seller, complete banking and tax details (and applicable identity verification), provide listing and usage materials, run the AMI policy scan, and submit the product for AWS review. AWS requires no critical or high-severity unpatched vulnerabilities or malware in Marketplace AMIs. See the current [seller registration](https://docs.aws.amazon.com/marketplace/latest/userguide/seller-account-registering.html), [AMI requirements](https://docs.aws.amazon.com/marketplace/latest/userguide/product-and-ami-policies.html), and [publishing steps](https://docs.aws.amazon.com/marketplace/latest/userguide/ami-single-ami-products.html).

## Updating

Update `AMAZON_EKS_AMI_REF` only after reviewing the upstream EKS AMI release and Nitro Sandbox component changes. Rebuild for each supported Kubernetes version, architecture, and Region. When guest artifacts change, regenerate confidential workload Cedar policy measurements and update KMS conditions before rolling out the new image.

## References

- [AWS: Create and update a Nitro Sandbox AMI](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-ami-create-update.html)
- [AWS-maintained Amazon EKS AMI build specification](https://github.com/awslabs/amazon-eks-ami)
- [AWS: Nitro Sandboxes on managed and self-managed node groups](https://docs.aws.amazon.com/eks/latest/userguide/sandboxing-isolated-setup.html)

## License

MIT
