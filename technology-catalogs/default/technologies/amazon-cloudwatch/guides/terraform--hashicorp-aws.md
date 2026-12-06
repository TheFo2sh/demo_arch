## Install

```hcl
# Terraform providers are installed by Terraform during initialization; declare hashicorp/aws in required_providers, then run:
terraform init
```

# Amazon CloudWatch with Terraform

The `hashicorp/aws` Terraform provider manages the specified Amazon CloudWatch resources: `aws_cloudwatch_dashboard`, `aws_cloudwatch_composite_alarm`, `aws_cloudwatch_metric_alarm`, and `aws_cloudwatch_metric_stream`.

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

## Dashboard

An `aws_cloudwatch_dashboard` defines a dashboard body containing monitoring widgets. The body is JSON, commonly produced with `jsonencode`:

```hcl
resource "aws_cloudwatch_dashboard" "application" {
  dashboard_name = "application-monitoring"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "text"
        width  = 12
        height = 3
        x      = 0
        y      = 0
        properties = {
          markdown = "# Application monitoring"
        }
      }
    ]
  })
}
```

## Metric alarm

An `aws_cloudwatch_metric_alarm` evaluates a CloudWatch metric and can define alarm actions. The metric configuration below is illustrative; adapt the namespace, metric name, dimensions, and thresholds to the service being monitored.

```hcl
resource "aws_cloudwatch_metric_alarm" "application_errors" {
  alarm_name          = "application-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "MyApplication"
  period              = 60
  statistic           = "Sum"
  threshold           = 0
  alarm_description   = "Application errors detected"
}
```

## Composite alarm

An `aws_cloudwatch_composite_alarm` combines the states of other alarms with an alarm rule. This lets one higher-level alarm represent multiple underlying conditions:

```hcl
resource "aws_cloudwatch_metric_alarm" "latency" {
  alarm_name          = "application-latency"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Latency"
  namespace           = "MyApplication"
  period              = 60
  statistic           = "Average"
  threshold           = 1
}

resource "aws_cloudwatch_composite_alarm" "application_health" {
  alarm_name = "application-health"
  alarm_rule = "ALARM(${aws_cloudwatch_metric_alarm.application_errors.alarm_name}) OR ALARM(${aws_cloudwatch_metric_alarm.latency.alarm_name})"
}
```

The composite alarm references the metric alarms by name, so Terraform creates the dependency automatically through interpolation.

## Metric stream

An `aws_cloudwatch_metric_stream` configures a stream of CloudWatch metrics to a destination. The exact destination configuration depends on the AWS integration being used:

```hcl
resource "aws_cloudwatch_metric_stream" "monitoring" {
  name          = "application-metrics"
  firehose_arn  = "arn:aws:firehose:us-east-1:123456789012:deliverystream/application-metrics"
  role_arn      = "arn:aws:iam::123456789012:role/cloudwatch-metric-stream"
  output_format = "json"
}
```

These resources can be used together: metric alarms evaluate metrics, composite alarms combine alarm states, dashboards present monitoring information, and metric streams deliver metrics to an external destination. The examples use only the specified CloudWatch resources; supporting AWS resources such as IAM roles and delivery streams are represented by their existing ARNs rather than declared here.