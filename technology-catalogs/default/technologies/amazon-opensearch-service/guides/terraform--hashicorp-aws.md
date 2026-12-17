## Install

```hcl
# Terraform providers are installed by Terraform from the required_providers declaration above
```

# Amazon OpenSearch Service with Terraform

The `hashicorp/aws` Terraform provider manages Amazon OpenSearch Service resources. This guide covers the specified resources: `aws_opensearch_application`, `aws_opensearch_domain`, `aws_opensearch_package`, `aws_opensearch_outbound_connection`, `aws_opensearch_vpc_endpoint`, and `aws_opensearch_inbound_connection_accepter`.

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

## Create an OpenSearch domain

An `aws_opensearch_domain` represents an Amazon OpenSearch Service domain:

```hcl
resource "aws_opensearch_domain" "main" {
  domain_name    = "example-domain"
  engine_version = "OpenSearch_2.11"

  cluster_config {
    instance_type  = "t3.small.search"
    instance_count = 1
  }

  ebs_options {
    ebs_enabled = true
    volume_size = 10
    volume_type = "gp3"
  }
}
```

## Configure OpenSearch applications

Use `aws_opensearch_application` to declare an OpenSearch application. An application can be managed alongside an OpenSearch domain when the application is part of the service configuration:

```hcl
resource "aws_opensearch_application" "main" {
  name = "example-application"
}
```

## Manage OpenSearch packages

An `aws_opensearch_package` manages an OpenSearch package. The package can be associated with a domain using the domain association resource supported by the provider configuration for that package:

```hcl
resource "aws_opensearch_package" "main" {
  package_name = "example-package"
  package_type = "TXT-DICTIONARY"
  package_source {
    s3_bucket_name = "example-bucket"
    s3_key         = "packages/example.txt"
  }
}
```

## Configure outbound connections

Use `aws_opensearch_outbound_connection` to declare an outbound connection from one OpenSearch domain to another:

```hcl
resource "aws_opensearch_outbound_connection" "main" {
  connection_alias = "example-outbound-connection"

  local_domain_info {
    owner_id    = "111111111111"
    region      = "us-east-1"
    domain_name = aws_opensearch_domain.main.domain_name
  }

  remote_domain_info {
    owner_id    = "111111111111"
    region      = "us-east-1"
    domain_name = "example-remote-domain"
  }
}
```

## Create a VPC endpoint

Use `aws_opensearch_vpc_endpoint` to configure a VPC endpoint for an OpenSearch domain:

```hcl
resource "aws_opensearch_vpc_endpoint" "main" {
  domain_arn = aws_opensearch_domain.main.arn

  vpc_options {
    subnet_ids         = ["subnet-0123456789abcdef0"]
    security_group_ids = ["sg-0123456789abcdef0"]
  }
}
```

## Accept an inbound connection

`aws_opensearch_inbound_connection_accepter` manages acceptance of an inbound OpenSearch connection. It relates to an existing inbound connection and is used to accept that connection:

```hcl
resource "aws_opensearch_inbound_connection_accepter" "main" {
  connection_id = "example-connection-id"
}
```

The domain, application, and package resources manage OpenSearch service objects. The outbound connection and inbound connection accepter resources manage connectivity between OpenSearch domains, while the VPC endpoint provides private VPC connectivity for a domain.