// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/86734879-dbe1-4afa-81b7-2c924dbe9fd6
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Aurora" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "86734879-dbe1-4afa-81b7-2c924dbe9fd6",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon Aurora",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/rds/aurora/",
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
