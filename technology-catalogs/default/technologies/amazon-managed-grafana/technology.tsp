// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/5df36ecd-c961-4493-93c8-486d958d2ce2
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Managed Grafana" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "5df36ecd-c961-4493-93c8-486d958d2ce2",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon Managed Grafana",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/grafana/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "managedService",
    ],
    platform: "aws",
    hosts: #[
      "system",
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
