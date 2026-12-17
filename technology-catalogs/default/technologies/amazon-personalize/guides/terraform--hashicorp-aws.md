## Install

```hcl
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
```

# `hashicorp/aws` Terraform provider

`hashicorp/aws` is a Terraform provider for lifecycle management of AWS resources, including `EC2`, `Lambda`, `EKS`, `ECS`, `VPC`, `S3`, `RDS`, `DynamoDB`, and more.

## Declaration

Declare the provider in `terraform.required_providers` and configure it with the AWS region:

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

## Example: `S3` bucket

The provider can manage an `S3` bucket with an `aws_s3_bucket` resource:

```hcl
resource "aws_s3_bucket" "example" {
  bucket = "example-application-data"
}
```

The provider also manages other AWS services, including `EC2`, `Lambda`, `EKS`, `ECS`, `VPC`, `RDS`, and `DynamoDB`, using their corresponding Terraform resources. Resource relationships are expressed by referencing one resource from another, allowing Terraform to determine the dependency order.

For example, an AWS resource can use an attribute from another resource:

```hcl
resource "aws_s3_bucket" "logs" {
  bucket = "example-application-logs"
}

resource "aws_s3_bucket" "application" {
  bucket = "example-application-data"

  tags = {
    LogBucket = aws_s3_bucket.logs.id
  }
}
```

Run Terraform using the usual workflow:

```shell
terraform init
terraform plan
terraform apply
```