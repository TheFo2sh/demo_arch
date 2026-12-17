// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/bb232c63-a686-4bef-8181-67432b48c990
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Elastic Kubernetes Service" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "bb232c63-a686-4bef-8181-67432b48c990",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon Elastic Kubernetes Service",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/eks/",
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
