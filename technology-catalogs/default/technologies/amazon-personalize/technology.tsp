// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/c1d9eb67-a9f6-4c9c-87b0-8d9c0349a612
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Personalize" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "c1d9eb67-a9f6-4c9c-87b0-8d9c0349a612",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon Personalize",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/personalize/",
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
