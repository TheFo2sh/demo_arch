// m1spec-artifact: technology dc70f057-bf89-437f-801f-b5cb5b89f572/21cb558e-33b6-4d53-8c4e-b258340a9fa8
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon CloudWatch" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "21cb558e-33b6-4d53-8c4e-b258340a9fa8",
  catalog: "dc70f057-bf89-437f-801f-b5cb5b89f572",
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
