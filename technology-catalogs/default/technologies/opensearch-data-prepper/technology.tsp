// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/241fcfab-f973-444b-bb42-fc1198db333e
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "OpenSearch Data Prepper" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "241fcfab-f973-444b-bb42-fc1198db333e",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "OpenSearch Data Prepper",
  description: "description.md",
  vendor: "OpenSearch Project",
  url: "https://opensearch.org/docs/latest/data-prepper/",
  icon: "/iconify/tdesign/data.svg",
  classification: #{
    types: #[
      "managedService",
      "thirdParty",
    ],
    platform: "aws",
    hosts: #[],
    decidedBy: "user",
  },
  usageGuides: #[
    #{
      packageManager: "other",
      package: "opensearchproject/data-prepper",
      file: "guides/other--opensearchproject-data-prepper.md",
    },
    #{
      packageManager: "terraform",
      package: "hashicorp/helm",
      file: "guides/terraform--hashicorp-helm.md",
    },
  ],
  configurations: #[],
  decisions: #[],
};
