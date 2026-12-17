// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/ffea71f8-e19f-4d08-8d8b-2b6fb1a1f66f
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Elastic Load Balancing" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "ffea71f8-e19f-4d08-8d8b-2b6fb1a1f66f",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Elastic Load Balancing",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/elasticloadbalancing/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "managedService",
    ],
    platform: "aws",
    hosts: #[],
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
