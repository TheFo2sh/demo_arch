// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/19788847-61e5-4240-8b0f-542b3ce2c944
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Route 53" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "19788847-61e5-4240-8b0f-542b3ce2c944",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon Route 53",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/route53/",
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
