## Install

```hcl
Terraform provider declaration:

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}
```
```

# Amazon EFS with Terraform

This guide uses the `hashicorp/aws` Terraform provider to manage the specified Amazon EFS resources: `aws_efs_file_system`, `aws_efs_access_point`, and `aws_efs_mount_target`.

## Provider declaration

Declare the provider in `required_providers` and configure the AWS region:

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

## Create an EFS file system

An `aws_efs_file_system` represents the EFS file system. The example enables encrypted storage:

```hcl
resource "aws_efs_file_system" "main" {
  encrypted = true

  tags = {
    Name = "example-efs"
  }
}
```

## Create an access point

An `aws_efs_access_point` provides an access point for clients connecting to the file system. It references the `aws_efs_file_system` resource:

```hcl
resource "aws_efs_access_point" "app" {
  file_system_id = aws_efs_file_system.main.id

  tags = {
    Name = "example-efs-app"
  }
}
```

## Create a mount target

An `aws_efs_mount_target` provides a mount target for the file system in a subnet. It also references the file system and requires a security group:

```hcl
resource "aws_efs_mount_target" "main" {
  file_system_id  = aws_efs_file_system.main.id
  subnet_id       = "subnet-0123456789abcdef0"
  security_groups = ["sg-0123456789abcdef0"]
}
```

The file system is the central resource. The access point and mount target both refer to its ID, while the mount target additionally connects the file system to a subnet and security group.