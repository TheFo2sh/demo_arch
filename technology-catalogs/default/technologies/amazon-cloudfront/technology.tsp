// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/8a4ac7ea-122a-487a-a3c1-1e0503942099
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon CloudFront" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "8a4ac7ea-122a-487a-a3c1-1e0503942099",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon CloudFront",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/cloudfront/",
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
