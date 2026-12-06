## Install

```hcl
Terraform provider declaration (no shell install command):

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

# Amazon EKS with Terraform

The `hashicorp/aws` Terraform provider manages Amazon Elastic Kubernetes Service (EKS) resources. This guide covers the listed EKS resources: `aws_eks_cluster`, `aws_eks_node_group`, and `aws_eks_fargate_profile`.

## Provider declaration

Declare the provider in `required_providers` and configure its AWS region:

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}
```

## EKS cluster

An `aws_eks_cluster` defines the Kubernetes control plane. It requires an IAM role and subnet IDs. The example assumes the referenced IAM role and subnets already exist.

```hcl
data "aws_iam_role" "eks_cluster" {
  name = "eks-cluster-role"
}

data "aws_subnets" "private" {
  filter {
    name   = "tag:Network"
    values = ["private"]
  }
}

resource "aws_eks_cluster" "main" {
  name     = "example-eks"
  role_arn = data.aws_iam_role.eks_cluster.arn

  vpc_config {
    subnet_ids = data.aws_subnets.private.ids
  }
}
```

The cluster supplies the control plane to which managed node groups and Fargate profiles can be attached.

## Managed node group

An `aws_eks_node_group` attaches managed worker nodes to an EKS cluster. It references the cluster name, an IAM role for the nodes, and subnets. The node group can depend on the cluster through its `cluster_name` reference.

```hcl
data "aws_iam_role" "node" {
  name = "eks-node-role"
}

resource "aws_eks_node_group" "general" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "general"
  node_role_arn   = data.aws_iam_role.node.arn
  subnet_ids      = data.aws_subnets.private.ids

  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 1
  }
}
```

## Fargate profile

An `aws_eks_fargate_profile` configures serverless pod execution for selected Kubernetes pods in an EKS cluster. It references the cluster, a Fargate pod execution role, and subnets. A selector determines which pods use the profile.

```hcl
data "aws_iam_role" "fargate" {
  name = "eks-fargate-pod-execution-role"
}

resource "aws_eks_fargate_profile" "apps" {
  cluster_name           = aws_eks_cluster.main.name
  fargate_profile_name   = "apps"
  pod_execution_role_arn = data.aws_iam_role.fargate.arn
  subnet_ids             = data.aws_subnets.private.ids

  selector {
    namespace = "apps"
  }
}
```

A cluster can have both managed node groups and Fargate profiles. Pods matching a Fargate profile selector use Fargate; node groups provide managed worker nodes for workloads scheduled onto them. The required IAM roles and networking resources are referenced here but are outside the listed EKS resource set.