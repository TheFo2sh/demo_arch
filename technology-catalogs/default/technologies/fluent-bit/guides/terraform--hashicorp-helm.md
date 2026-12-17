## Install

```hcl
# Terraform providers are installed by Terraform during initialization; no shell install command is required.
```

# Fluent Bit with Terraform and the `hashicorp/helm` provider

Fluent Bit is a lightweight logs and metrics collector and forwarder. In this package group, Terraform uses the `hashicorp/helm` provider to manage Helm releases, which can be used to deploy Fluent Bit to a Kubernetes cluster.

## Declare the provider

```hcl
terraform {
  required_providers {
    helm = {
      source = "hashicorp/helm"
    }
  }
}

provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}
```

## Deploy Fluent Bit with a Helm release

The `helm_release` resource declares a Helm chart release. Set the chart repository and chart according to the Fluent Bit chart distribution you intend to use, and provide any chart-specific configuration through `values` or `set` blocks.

```hcl
resource "helm_release" "fluent_bit" {
  name       = "fluent-bit"
  repository = "<fluent-bit-chart-repository>"
  chart      = "<fluent-bit-chart>"
  namespace  = "fluent-bit"

  create_namespace = true

  values = [yamlencode({
    # Add Fluent Bit chart values here.
  })]
}
```

Terraform creates or updates the Helm-managed Fluent Bit release when you apply the configuration, and removes the release when you destroy it. The exact chart values depend on the Fluent Bit Helm chart you choose.