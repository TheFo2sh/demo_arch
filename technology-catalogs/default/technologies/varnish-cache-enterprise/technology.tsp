// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/8f41262a-b4ed-4564-b7bf-dd3a5c908e83
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Varnish Cache Enterprise" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "8f41262a-b4ed-4564-b7bf-dd3a5c908e83",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Varnish Cache Enterprise",
  description: "description.md",
  vendor: "Varnish Software",
  url: "https://www.varnish-software.com/products/varnish-enterprise/",
  icon: "https://avatars3.githubusercontent.com/varnish",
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
      package: "varnish/varnish",
      file: "guides/terraform--varnish-varnish.md",
    },
  ],
  configurations: #[],
  decisions: #[],
};
