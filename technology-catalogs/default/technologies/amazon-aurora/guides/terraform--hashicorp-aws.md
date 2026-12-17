## Install

```hcl
# Terraform providers are declared in HCL; no shell install command applies
```

# Amazon Aurora with Terraform

Use the HashiCorp AWS provider, declared as `hashicorp/aws`, to provision and manage Amazon Aurora relational database clusters with Terraform. The package group identifies the provider but does not specify a pinned version.

## Declare the provider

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

## Configure an Aurora cluster

A minimal Aurora deployment uses an `aws_rds_cluster` resource for the database cluster and one or more `aws_rds_cluster_instance` resources for instances attached to that cluster:

```hcl
resource "aws_rds_cluster" "aurora" {
  cluster_identifier = "example-aurora-cluster"
  engine             = "aurora-mysql"
  database_name      = "exampledb"
  master_username    = "admin"
  master_password    = "replace-with-a-secure-password"
}

resource "aws_rds_cluster_instance" "aurora" {
  identifier         = "example-aurora-instance"
  cluster_identifier  = aws_rds_cluster.aurora.id
  instance_class      = "db.r6g.large"
  engine              = aws_rds_cluster.aurora.engine
}
```

The `aws_rds_cluster` resource represents the Aurora cluster. The `aws_rds_cluster_instance` resource represents a database instance associated with that cluster through `cluster_identifier`. Configure credentials securely rather than committing the example password to source control.