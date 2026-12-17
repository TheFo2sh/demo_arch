# Amazon Managed Service for Prometheus with Terraform

Terraform uses the `hashicorp/aws` provider to manage Amazon Managed Service for Prometheus resources. This package covers `aws_prometheus_workspace`, `aws_prometheus_scraper`, `aws_prometheus_alert_manager_definition`, and `aws_prometheus_rule_group_namespace`.

## Provider declaration

Declare the provider in `required_providers` and configure it for the AWS region where the AMP resources will be created:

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

## Workspace

An `aws_prometheus_workspace` creates an AMP workspace. The workspace can then be referenced by the scraper, alert manager definition, and rule group namespace:

```hcl
resource "aws_prometheus_workspace" "main" {
  alias = "example-workspace"
}
```

## Scraper

An `aws_prometheus_scraper` configures scraping for an AMP workspace. Its configuration is supplied as YAML or JSON through `scrape_configuration`, and its destination workspace is identified with `destination.workspace_arn`:

```hcl
resource "aws_prometheus_scraper" "main" {
  alias = "example-scraper"

  destination {
    workspace_arn = aws_prometheus_workspace.main.arn
  }

  scrape_configuration = <<-EOT
    global:
      scrape_interval: 30s
    scrape_configs:
      - job_name: example
        static_configs:
          - targets: ["localhost:9090"]
  EOT
}
```

## Alert manager definition

An `aws_prometheus_alert_manager_definition` associates an alert manager definition with the workspace. The definition is supplied as YAML or JSON:

```hcl
resource "aws_prometheus_alert_manager_definition" "main" {
  workspace_id = aws_prometheus_workspace.main.id

  definition = <<-EOT
    alertmanager_config: |
      route:
        receiver: example
      receivers:
        - name: example
  EOT
}
```

## Rule group namespace

An `aws_prometheus_rule_group_namespace` associates recording or alerting rules with the workspace. The rule groups are supplied as YAML or JSON:

```hcl
resource "aws_prometheus_rule_group_namespace" "main" {
  name         = "example-rules"
  workspace_id = aws_prometheus_workspace.main.id

  data = <<-EOT
    groups:
      - name: example
        rules:
          - record: example:up
            expr: up
  EOT
}
```

The workspace is the central AMP resource: the scraper sends scraped data to it, while the alert manager definition and rule group namespace are configured on it. Apply the configuration with standard Terraform commands such as `terraform init`, `terraform plan`, and `terraform apply` after providing the required AWS authentication configuration.