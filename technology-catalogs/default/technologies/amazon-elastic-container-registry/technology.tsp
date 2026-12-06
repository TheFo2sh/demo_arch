// m1spec-artifact: technology 73e711c9-aee5-447a-8d4e-79e5be4fd01c/ede7073d-032b-41e0-8314-2a3aff8d8e42
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Elastic Container Registry" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "ede7073d-032b-41e0-8314-2a3aff8d8e42",
  catalog: "73e711c9-aee5-447a-8d4e-79e5be4fd01c",
  catalogName: "Default",
  name: "Amazon Elastic Container Registry",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/ecr/",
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
