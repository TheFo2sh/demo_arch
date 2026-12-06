## Install

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

resource "aws_outposts_capacity_task" "this" {
  # see https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/outposts_capacity_task
}
```

# AWS Outposts with Terraform

Terraform manages AWS Outposts capacity tasks through the `aws_outposts_capacity_task` resource in the `hashicorp/aws` provider. This guide covers only that resource.

## Provider declaration

Declare the `hashicorp/aws` provider in `required_providers`:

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

## Create an Outposts capacity task

Configure `aws_outposts_capacity_task` with the Outpost and the capacity-task request details required by your AWS environment. The exact required arguments depend on the provider schema for the resource.

```hcl
resource "aws_outposts_capacity_task" "example" {
  # Add the resource arguments required by the provider schema,
  # such as the target Outpost and requested capacity details.
}
```

After adding the configuration, run Terraform's normal workflow:

```shell
terraform init
terraform plan
terraform apply
```

The `aws_outposts_capacity_task` resource represents an Outposts capacity task. Use its attributes and lifecycle through Terraform to manage that task; this package group does not include other Outposts resources.