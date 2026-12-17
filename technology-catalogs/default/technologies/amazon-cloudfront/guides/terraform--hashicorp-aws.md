## Install

```hcl
# Terraform providers are installed by Terraform during initialization; declare hashicorp/aws in required_providers, then run:
terraform init
```

# Amazon CloudFront with Terraform

The `hashicorp/aws` Terraform provider manages the specified Amazon CloudFront resources: `aws_cloudfront_distribution`, `aws_cloudfront_function`, and `aws_cloudfront_cache_policy`.

## Provider declaration

Declare the provider in Terraform configuration with a `required_providers` entry:

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}
```

Configure the AWS provider as appropriate for your environment:

```hcl
provider "aws" {
  region = "us-east-1"
}
```

## CloudFront function

Define an `aws_cloudfront_function` with JavaScript code for a lightweight viewer-request transformation. The function can then be associated with a cache behavior in an `aws_cloudfront_distribution`:

```hcl
resource "aws_cloudfront_function" "rewrite" {
  name    = "viewer-request-rewrite"
  runtime = "cloudfront-js-1.0"
  publish = true

  code = <<-EOT
function handler(event) {
  var request = event.request;
  if (request.uri === "/") {
    request.uri = "/index.html";
  }
  return request;
}
EOT
}
```

## Cache policy

Create an `aws_cloudfront_cache_policy` to define caching behavior for a distribution. This example configures a policy that caches based on the request's query strings:

```hcl
resource "aws_cloudfront_cache_policy" "example" {
  name        = "example-cache-policy"
  comment     = "Cache policy for the example distribution"
  default_ttl = 3600
  max_ttl     = 86400
  min_ttl     = 0

  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }

    headers_config {
      header_behavior = "none"
    }

    query_strings_config {
      query_string_behavior = "all"
    }

    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip  = true
  }
}
```

## Distribution

An `aws_cloudfront_distribution` defines the CloudFront distribution, including its origin, default cache behavior, viewer protocol policy, and the related function and cache policy:

```hcl
resource "aws_cloudfront_distribution" "example" {
  enabled = true

  origin {
    domain_name = "example.com"
    origin_id   = "example-origin"
  }

  default_cache_behavior {
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    target_origin_id       = "example-origin"
    viewer_protocol_policy = "redirect-to-https"

    cache_policy_id = aws_cloudfront_cache_policy.example.id

    function_association {
      event_type   = "viewer-request"
      function_arn = aws_cloudfront_function.rewrite.arn
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}
```

The distribution references the cache policy through `cache_policy_id` and the CloudFront function through a `function_association`. These resources therefore work together as follows: the distribution sends requests to its configured origin, applies the cache policy to its default cache behavior, and invokes the function for the associated request event.