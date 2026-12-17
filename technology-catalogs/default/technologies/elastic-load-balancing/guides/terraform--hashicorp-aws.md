# AWS Elastic Load Balancing with Terraform

The `hashicorp/aws` Terraform provider manages the specified AWS Elastic Load Balancing resources: `aws_lb`, `aws_lb_listener`, `aws_lb_listener_rule`, and `aws_lb_target_group`.

## Provider declaration

Declare the provider in `required_providers` and configure it with the AWS settings required by your environment:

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

## Minimal load balancer configuration

The following example creates an application load balancer, a target group, a listener, and a listener rule. The listener forwards requests to the target group, while the rule provides an additional path-based forwarding configuration.

```hcl
resource "aws_lb" "app" {
  name               = "app-lb"
  load_balancer_type = "application"
  subnets            = var.subnet_ids
  security_groups    = var.security_group_ids
}

resource "aws_lb_target_group" "app" {
  name     = "app-targets"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}

resource "aws_lb_listener_rule" "app_path" {
  listener_arn = aws_lb_listener.http.arn
  priority     = 100

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }

  condition {
    path_pattern {
      values = ["/app/*"]
    }
  }
}
```

In this configuration, `aws_lb` defines the load balancer. `aws_lb_target_group` defines the destination for routed traffic. `aws_lb_listener` accepts traffic on the load balancer and supplies a default action. `aws_lb_listener_rule` adds listener-specific routing behavior and references the listener and target group through Terraform expressions.

The example expects these input variables:

```hcl
variable "subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
}

variable "vpc_id" {
  type = string
}
```

After creating the configuration, use the normal Terraform workflow to initialize the `hashicorp/aws` provider, review the proposed changes, and apply them.