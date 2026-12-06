# Amazon ECR with Terraform

Amazon Elastic Container Registry (ECR) resources are provided by the HashiCorp `hashicorp/aws` Terraform provider. Declare the provider in `required_providers`, configure the AWS region, and then define the ECR resources you need.

## Provider declaration

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
```

## ECR repository and registry configuration

The following example declares an ECR repository and configures registry-level settings. The repository provides the container image storage location; the account, replication, and scanning resources configure registry behavior.

```hcl
resource "aws_ecr_repository" "application" {
  name = "application"
}

resource "aws_ecr_account_setting" "registry" {
  name  = "REGISTRY_POLICY_TEXT"
  value = jsonencode({
    Version = "2012-10-17"
    Statement = []
  })
}

resource "aws_ecr_replication_configuration" "registry" {
  replication_configuration {
    rule {
      destination {
        region      = "us-west-2"
        registry_id = "123456789012"
      }
    }
  }
}

resource "aws_ecr_registry_scanning_configuration" "registry" {
  scan_type = "BASIC"

  rule {
    scan_frequency = "SCAN_ON_PUSH"

    repository_filter {
      filter      = "application"
      filter_type = "WILDCARD"
    }
  }
}
```

Use `aws_ecr_repository` for the repository itself. Use `aws_ecr_account_setting` for an account-level ECR setting, `aws_ecr_replication_configuration` for registry replication rules, and `aws_ecr_registry_scanning_configuration` for registry image-scanning behavior. The registry-level resources are separate from the repository resource and can be configured alongside it.

The package is identified as `hashicorp/aws`, and the examples cover exactly these ECR resources: `aws_ecr_repository`, `aws_ecr_account_setting`, `aws_ecr_replication_configuration`, and `aws_ecr_registry_scanning_configuration`.