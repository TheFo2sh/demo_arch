// m1spec-artifact: technology 73e711c9-aee5-447a-8d4e-79e5be4fd01c/1a67e842-3f2a-4790-8203-c7e72692bd31
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "AWS Outposts" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "1a67e842-3f2a-4790-8203-c7e72692bd31",
  catalog: "73e711c9-aee5-447a-8d4e-79e5be4fd01c",
  catalogName: "Default",
  name: "AWS Outposts",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/outposts/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "managedService",
      "computePlatform",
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
