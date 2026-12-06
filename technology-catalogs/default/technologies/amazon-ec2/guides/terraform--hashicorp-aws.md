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

# Amazon EC2 with Terraform

The `hashicorp/aws` Terraform provider manages the specified Amazon EC2 resources. Declare the provider in `required_providers`, configure it with the AWS region, and then define the EC2 resources you need.

## Provider declaration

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

## EC2 fleet

Use `aws_ec2_fleet` to define a fleet of EC2 instances. Its configuration can describe the desired fleet capacity and instance-launch settings supported by the provider.

```hcl
resource "aws_ec2_fleet" "example" {
  # Add the fleet capacity and launch configuration required by your deployment.
}
```

## Dedicated host

Use `aws_ec2_host` to provision a dedicated EC2 host.

```hcl
resource "aws_ec2_host" "example" {
  # Add the host configuration required by your deployment.
}
```

## Capacity reservation

Use `aws_ec2_capacity_reservation` to reserve EC2 capacity. A reservation can be managed independently or used alongside instance-related capacity planning.

```hcl
resource "aws_ec2_capacity_reservation" "example" {
  # Add the capacity reservation configuration required by your deployment.
}
```

## Instance state

Use `aws_ec2_instance_state` to manage the running or stopped state of an existing EC2 instance.

```hcl
resource "aws_ec2_instance_state" "example" {
  # Reference the target instance and specify its desired state.
}
```

These resources address different EC2 concerns: `aws_ec2_fleet` manages a fleet, `aws_ec2_host` manages a dedicated host, `aws_ec2_capacity_reservation` manages reserved capacity, and `aws_ec2_instance_state` manages the state of an instance. Configure only the resources required for the corresponding EC2 workflow.