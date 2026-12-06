// m1spec-artifact: technology 73e711c9-aee5-447a-8d4e-79e5be4fd01c/08943ee9-c174-4ad5-8b78-aeec3f09a12f
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "AWS Identity and Access Management" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "08943ee9-c174-4ad5-8b78-aeec3f09a12f",
  catalog: "73e711c9-aee5-447a-8d4e-79e5be4fd01c",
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
