## Install

```hcl
# Terraform providers are installed by Terraform; declare hashicorp/helm in required_providers as shown above
```

# OpenSearch Data Prepper with Terraform and Helm

The package group contains `hashicorp/helm`, the Terraform provider for managing Helm releases. Use it to deploy the official OpenSearch Data Prepper Docker image as a Helm release. Data Prepper can then collect, transform, and route observability data to OpenSearch.

## Provider declaration

```hcl
terraform {
  required_providers {
    helm = {
      source = "hashicorp/helm"
    }
  }
}
```

## Helm provider configuration

Configure the `helm` provider to connect to the Kubernetes cluster where Data Prepper will run. The connection details depend on the cluster environment.

```hcl
provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}
```

## Deploy Data Prepper

The following example installs a Helm chart named `opensearch-data-prepper` from a local chart directory. Set the chart's image repository and tag values to the official OpenSearch Data Prepper Docker image and the version selected by your deployment.

```hcl
resource "helm_release" "data_prepper" {
  name       = "opensearch-data-prepper"
  namespace  = "observability"
  chart      = "./charts/data-prepper"
  create_namespace = true

  set {
    name  = "image.repository"
    value = "opensearchproject/data-prepper"
  }

  set {
    name  = "image.tag"
    value = "<data-prepper-version>"
  }
}
```

The chart should define the Kubernetes workload that runs the official Data Prepper image and configure its pipelines for collecting, transforming, and routing observability data to OpenSearch. The `helm_release` resource manages that chart installation; Terraform does not directly manage Data Prepper pipelines through `hashicorp/helm`.

## Applying the configuration

Run Terraform from the directory containing the configuration:

```shell
terraform init
terraform plan
terraform apply
```