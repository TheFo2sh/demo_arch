## Install

```hcl
# Terraform providers are installed by Terraform from the required_providers declaration above; there is no separate shell install command.
```

# Varnish Cache Enterprise with Terraform

The `varnish/varnish` Terraform provider manages Varnish Cache Enterprise resources. The package does not specify individual resources, so this guide covers provider declaration and configuration only.

## Declare the provider

Add `varnish/varnish` to `required_providers` and configure the provider:

```hcl
terraform {
  required_providers {
    varnish = {
      source = "varnish/varnish"
    }
  }
}

provider "varnish" {
  # Add the provider configuration required by your Varnish Cache Enterprise environment.
}
```

Run Terraform using the provider configuration:

```sh
terraform init
terraform plan
terraform apply
```

The provider's available Varnish Cache Enterprise resources and their configuration arguments are defined by the provider documentation.