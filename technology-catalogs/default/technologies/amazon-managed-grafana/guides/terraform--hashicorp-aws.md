## Install

```hcl
# Terraform providers are installed from the required_providers declaration; no shell install command applies.
```

# Amazon Managed Grafana with Terraform

The `hashicorp/aws` Terraform provider manages Amazon Managed Grafana resources. This guide covers the `aws_grafana_workspace` resource.

## Provider declaration

Declare the provider in `required_providers` and configure it with the AWS region where the Managed Grafana workspace should be created:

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

## Create a workspace

Use `aws_grafana_workspace` to declare an Amazon Managed Grafana workspace. The `name` identifies the workspace, and `account_access_type` configures how the workspace is accessed within the AWS account.

```hcl
resource "aws_grafana_workspace" "example" {
  name                = "example-grafana"
  account_access_type = "CURRENT_ACCOUNT"
}
```

The workspace is managed through Terraform as a single `aws_grafana_workspace` resource. No other resources are included in the specified package scope.