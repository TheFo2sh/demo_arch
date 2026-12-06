// m1spec-artifact: technology 16ce9ff1-e1eb-47fd-9a36-883aabb38cc3/fc46412f-fe88-4f6f-ac4a-a10eb734bcea
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon EC2" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "fc46412f-fe88-4f6f-ac4a-a10eb734bcea",
  catalog: "16ce9ff1-e1eb-47fd-9a36-883aabb38cc3",
  catalogName: "Default",
  name: "Amazon EC2",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/ec2/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "computePlatform",
    ],
    platform: "aws",
    hosts: #[
      "system",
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
