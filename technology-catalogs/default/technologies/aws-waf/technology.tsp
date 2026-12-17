// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/e5223ad4-afbc-40b7-984c-a307012a9bee
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "AWS WAF" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "e5223ad4-afbc-40b7-984c-a307012a9bee",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "AWS WAF",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/waf/",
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
