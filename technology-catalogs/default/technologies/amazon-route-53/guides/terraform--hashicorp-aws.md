## Install

```hcl
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
```

# Amazon Route 53 with Terraform

Terraform’s `hashicorp/aws` provider manages the specified Amazon Route 53 resources: `aws_route53_zone`, `aws_route53_record`, `aws_route53_health_check`, and `aws_route53_zone_association`.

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

## Create a hosted zone and DNS record

An `aws_route53_zone` represents a hosted zone. An `aws_route53_record` adds a DNS record to that zone and can reference the zone’s ID.

```hcl
resource "aws_route53_zone" "primary" {
  name = "example.com"
}

resource "aws_route53_record" "www" {
  zone_id = aws_route53_zone.primary.zone_id
  name    = "www.example.com"
  type    = "A"
  ttl     = 300
  records = ["192.0.2.10"]
}
```

## Configure a health check

An `aws_route53_health_check` defines a Route 53 health check. Its ID can be used by a DNS record when associating the record with health-check status.

```hcl
resource "aws_route53_health_check" "web" {
  fqdn              = "www.example.com"
  port              = 443
  type              = "HTTPS"
  resource_path     = "/"
  request_interval  = 30
  failure_threshold = 3
}

resource "aws_route53_record" "healthy_www" {
  zone_id         = aws_route53_zone.primary.zone_id
  name            = "healthy.example.com"
  type            = "A"
  ttl             = 60
  records         = ["192.0.2.10"]
  health_check_id = aws_route53_health_check.web.id
}
```

## Associate a hosted zone with another VPC

An `aws_route53_zone_association` associates a hosted zone with a VPC. The hosted zone and VPC must be represented by the corresponding resource identifiers.

```hcl
resource "aws_route53_zone_association" "private_zone" {
  zone_id = aws_route53_zone.primary.zone_id
  vpc_id  = "vpc-0123456789abcdef0"
}
```

The examples use only the Route 53 resources listed for this package: hosted zones, records, health checks, and zone associations.