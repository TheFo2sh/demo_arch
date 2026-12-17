// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/ce0276ca-97b5-435f-9fd6-e76643176af5
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon ElastiCache for Redis" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "ce0276ca-97b5-435f-9fd6-e76643176af5",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Amazon ElastiCache for Redis",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/elasticache/redis/",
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
