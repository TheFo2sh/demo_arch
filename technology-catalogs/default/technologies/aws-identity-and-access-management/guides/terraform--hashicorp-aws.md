## Install

```hcl
# Terraform providers are installed by declaring hashicorp/aws in required_providers, then running:
terraform init
```

# AWS IAM with Terraform

The `hashicorp/aws` Terraform provider manages the specified AWS IAM resources: `aws_iam_group`, `aws_iam_policy`, `aws_iam_role`, and `aws_iam_user`.

## Provider declaration

Declare the provider in `required_providers` and configure it with the AWS settings appropriate for your environment:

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

## Minimal IAM configuration

The following example creates an `aws_iam_user`, an `aws_iam_group`, and an `aws_iam_role`. It defines an `aws_iam_policy`, attaches that policy to the group, and uses a trust policy for the role. The user is added to the group, so the user receives the permissions granted through the group policy.

```hcl
data "aws_iam_policy_document" "read_only" {
  statement {
    effect = "Allow"

    actions   = ["s3:GetObject"]
    resources = ["arn:aws:s3:::example-bucket/*"]
  }
}

resource "aws_iam_policy" "read_only" {
  name   = "example-read-only"
  policy = data.aws_iam_policy_document.read_only.json
}

resource "aws_iam_group" "developers" {
  name = "example-developers"
}

resource "aws_iam_group_policy_attachment" "developers_read_only" {
  group      = aws_iam_group.developers.name
  policy_arn = aws_iam_policy.read_only.arn
}

resource "aws_iam_user" "developer" {
  name = "example-developer"
}

resource "aws_iam_user_group_membership" "developer" {
  user   = aws_iam_user.developer.name
  groups = [aws_iam_group.developers.name]
}

data "aws_iam_policy_document" "role_trust" {
  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::123456789012:root"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "example" {
  name               = "example-role"
  assume_role_policy = data.aws_iam_policy_document.role_trust.json
}
```

The `aws_iam_policy` resource defines reusable permissions. The `aws_iam_group` resource groups users, while `aws_iam_user_group_membership` places an `aws_iam_user` in that group. The `aws_iam_group_policy_attachment` connects the managed policy to the group. The `aws_iam_role` resource defines a role and its trust policy; the trust policy determines which principal may assume the role. The example uses `aws_iam_policy_document` data sources to construct policy JSON for the resources that consume it.

Apply the configuration with standard Terraform workflow:

```sh
terraform init
terraform plan
terraform apply
```

This package group covers only the listed IAM resources and their direct configuration relationships.