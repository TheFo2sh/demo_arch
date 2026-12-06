# Amazon VPC with Terraform

The `hashicorp/aws` provider manages Amazon Virtual Private Cloud resources. This guide covers the specified resources: `aws_vpc`, `aws_subnet`, `aws_internet_gateway`, `aws_nat_gateway`, `aws_route_table`, `aws_route`, `aws_security_group`, and `aws_vpc_endpoint`.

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

## Create a VPC and subnet

An `aws_vpc` provides the network boundary. An `aws_subnet` is created inside that VPC and uses a CIDR range contained by the VPC CIDR range.

```hcl
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
}
```

## Add internet connectivity and routing

An `aws_internet_gateway` connects the VPC to the internet. An `aws_route_table` contains routes, and an `aws_route` can direct traffic to the internet gateway. Associate subnets with route tables as needed; the following example creates the route and uses the route table with the subnet.

```hcl
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route" "internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
```

`aws_route_table_association` is shown only to connect the specified subnet and route table; it is not a package resource covered by this guide.

## Add a NAT gateway

An `aws_nat_gateway` provides a NAT gateway that can be referenced by a route. A NAT gateway generally requires an elastic IP address, represented here by a Terraform-managed value.

```hcl
resource "aws_eip" "nat" {
  domain = "vpc"
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public.id
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route" "private_to_nat" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main.id
}
```

## Configure a security group

An `aws_security_group` defines network traffic rules for resources in the VPC. The example permits inbound HTTP traffic and allows outbound traffic.

```hcl
resource "aws_security_group" "web" {
  name   = "web"
  vpc_id = aws_vpc.main.id

  ingress {
    protocol    = "tcp"
    from_port   = 80
    to_port     = 80
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}
```

## Create a VPC endpoint

An `aws_vpc_endpoint` connects a VPC to a service through a VPC endpoint. Its `service_name` is service-specific.

```hcl
resource "aws_vpc_endpoint" "service" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.us-east-1.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_route_table.private.id]
}
```

The VPC resources relate through references: subnets belong to the VPC, gateways attach to the VPC, route tables belong to the VPC, routes target gateways, security groups belong to the VPC, and the endpoint connects to the VPC and can use route tables.