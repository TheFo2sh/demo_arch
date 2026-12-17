// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/ce0ef5d5-77fd-4f1f-87b7-4096de75fbb0
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Managed Service for Prometheus" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "ce0ef5d5-77fd-4f1f-87b7-4096de75fbb0",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon Managed Service for Prometheus",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/prometheus/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "managedService",
      "dataPlatform",
    ],
    platform: "aws",
    hosts: #[
      "database",
    ],
    decidedBy: "user",
  },
  usageGuides: #[
    #{
      packageManager: "terraform",
      package: "hashicorp/aws",
      file: "guides/terraform--hashicorp-aws.md",
    },
  ],
  configurations: #[],
  decisions: #[],
};
