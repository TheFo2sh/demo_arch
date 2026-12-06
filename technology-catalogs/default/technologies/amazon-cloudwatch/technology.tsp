// m1spec-artifact: technology 16ce9ff1-e1eb-47fd-9a36-883aabb38cc3/21cb558e-33b6-4d53-8c4e-b258340a9fa8
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon CloudWatch" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "21cb558e-33b6-4d53-8c4e-b258340a9fa8",
  catalog: "16ce9ff1-e1eb-47fd-9a36-883aabb38cc3",
  catalogName: "Default",
  name: "Amazon CloudWatch",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/cloudwatch/",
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
