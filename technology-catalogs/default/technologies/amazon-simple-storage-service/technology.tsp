// m1spec-artifact: technology 16ce9ff1-e1eb-47fd-9a36-883aabb38cc3/b4491b50-81ee-4863-9e3b-0a82fb2cb02a
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Simple Storage Service" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "b4491b50-81ee-4863-9e3b-0a82fb2cb02a",
  catalog: "16ce9ff1-e1eb-47fd-9a36-883aabb38cc3",
  catalogName: "Default",
  name: "Amazon Simple Storage Service",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/s3/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "managedService",
      "dataPlatform",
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
