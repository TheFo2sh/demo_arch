// m1spec-artifact: technology 16ce9ff1-e1eb-47fd-9a36-883aabb38cc3/08943ee9-c174-4ad5-8b78-aeec3f09a12f
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "AWS Identity and Access Management" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "08943ee9-c174-4ad5-8b78-aeec3f09a12f",
  catalog: "16ce9ff1-e1eb-47fd-9a36-883aabb38cc3",
  catalogName: "Default",
  name: "AWS Identity and Access Management",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/iam/",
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
