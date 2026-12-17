// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/817cbcbb-ae9b-4a5a-972c-ba460f9be708
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Fluent Bit" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "817cbcbb-ae9b-4a5a-972c-ba460f9be708",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Fluent Bit",
  description: "description.md",
  vendor: "Fluent Bit",
  url: "https://fluentbit.io/",
  icon: "/iconify/thesvg/fluent-bit.svg",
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
      package: "fluent/fluent-bit",
      file: "guides/other--fluent-fluent-bit.md",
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
