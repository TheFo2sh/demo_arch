// m1spec-artifact: technology dc70f057-bf89-437f-801f-b5cb5b89f572/78ed66cd-048c-4637-9f95-d5809da69d5c
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Virtual Private Cloud" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "78ed66cd-048c-4637-9f95-d5809da69d5c",
  catalog: "dc70f057-bf89-437f-801f-b5cb5b89f572",
  catalogName: "Default",
  name: "Amazon Virtual Private Cloud",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/vpc/",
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
