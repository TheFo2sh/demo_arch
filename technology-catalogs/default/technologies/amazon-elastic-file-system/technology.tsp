// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/824eeca9-97a1-4650-a633-31b87692b26c
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Elastic File System" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "824eeca9-97a1-4650-a633-31b87692b26c",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon Elastic File System",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/efs/",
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
