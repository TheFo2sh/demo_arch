// m1spec-artifact: technology 16ce9ff1-e1eb-47fd-9a36-883aabb38cc3/bb232c63-a686-4bef-8181-67432b48c990
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Elastic Kubernetes Service" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "bb232c63-a686-4bef-8181-67432b48c990",
  catalog: "16ce9ff1-e1eb-47fd-9a36-883aabb38cc3",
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
