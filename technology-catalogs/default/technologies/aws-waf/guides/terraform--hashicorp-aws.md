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

# AWS WAF Classic with Terraform

The HashiCorp `aws` Terraform provider exposes AWS WAF Classic resources. Declare the provider in `required_providers`, configure it with your AWS settings, and then define the WAF Classic resources.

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

## Minimal resource relationships

An `aws_waf_ipset` defines IP addresses to match. An `aws_waf_rule` contains predicates, such as an IP-set predicate, and an `aws_waf_rule_group` can contain rules. An `aws_waf_web_acl` defines the web ACL that evaluates rules and rule groups.

The following example shows the resource relationships using AWS WAF Classic resource types:

```hcl
resource "aws_waf_ipset" "blocked_ips" {
  name = "blocked-ips"

  ip_set_descriptor {
    type  = "IPV4"
    value = "203.0.113.10/32"
  }
}

resource "aws_waf_rule" "block_ip" {
  name        = "block-ip"
  metric_name = "BlockIP"

  predicate {
    data_id = aws_waf_ipset.blocked_ips.id
    negated = false
    type    = "IPMatch"
  }
}

resource "aws_waf_rule_group" "blocking_rules" {
  name        = "blocking-rules"
  metric_name = "BlockingRules"

  activated_rule {
    action {
      type = "BLOCK"
    }

    priority = 1
    rule_id  = aws_waf_rule.block_ip.id
    type     = "REGULAR"
  }
}

resource "aws_waf_web_acl" "example" {
  name        = "example-web-acl"
  metric_name = "ExampleWebACL"

  default_action {
    type = "ALLOW"
  }

  rules {
    action {
      type = "BLOCK"
    }

    priority = 1
    rule_id  = aws_waf_rule.block_ip.id
    type     = "REGULAR"
  }

  rules {
    priority = 2
    rule_id  = aws_waf_rule_group.blocking_rules.id
    type     = "GROUP"
  }
}
```

The example defines all four supported WAF Classic resource types in this package: `aws_waf_ipset`, `aws_waf_rule`, `aws_waf_rule_group`, and `aws_waf_web_acl`. The `aws_waf_web_acl` can reference an individual `aws_waf_rule`, a rule group, or both. Configure the resulting web ACL according to the AWS WAF Classic integration that will use it.