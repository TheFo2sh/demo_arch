## Install

```hcl
# Terraform providers are installed by Terraform from the required_providers declaration; no shell install command applies.
```

# Amazon S3 with Terraform

The `hashicorp/aws` Terraform provider manages Amazon S3 resources. This guide covers the listed resources: `aws_s3_bucket`, `aws_s3_object`, and `aws_s3_bucket_versioning`.

## Provider declaration

Declare the provider in `required_providers` and configure it with the appropriate AWS settings for your environment:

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

## Create a bucket and enable versioning

Use `aws_s3_bucket` to declare the bucket. Configure versioning for that bucket with `aws_s3_bucket_versioning`, referring to the bucket's ID:

```hcl
resource "aws_s3_bucket" "documents" {
  bucket = "example-documents-bucket"
}

resource "aws_s3_bucket_versioning" "documents" {
  bucket = aws_s3_bucket.documents.id

  versioning_configuration {
    status = "Enabled"
  }
}
```

The `aws_s3_bucket_versioning` resource is associated with the `aws_s3_bucket` through its `bucket` argument.

## Upload an object

Use `aws_s3_object` to place an object in the bucket. Its `bucket` argument references the bucket declared by `aws_s3_bucket`, and `key` identifies the object's path within the bucket:

```hcl
resource "aws_s3_object" "readme" {
  bucket = aws_s3_bucket.documents.id
  key    = "readme.txt"
  source = "./readme.txt"
}
```

Together, these resources declare an S3 bucket, enable versioning for it, and upload an object to it. The referenced attributes create the required Terraform dependencies.