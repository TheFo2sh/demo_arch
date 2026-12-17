// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/a61308ce-b4f1-4157-8df7-48b7e49a4e34
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon OpenSearch Service" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "a61308ce-b4f1-4157-8df7-48b7e49a4e34",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon OpenSearch Service",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/opensearch-service/",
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
