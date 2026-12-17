// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/a9ee3cba-7ee0-451f-bd48-f62c7ae269dd
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Nginx" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "a9ee3cba-7ee0-451f-bd48-f62c7ae269dd",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "Nginx",
  description: "description.md",
  vendor: "F5",
  url: "https://nginx.org/",
  icon: "/iconify/material-icon-theme/nginx.svg",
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
      packageManager: "other",
      package: "library/nginx",
      file: "guides/other--library-nginx.md",
    },
  ],
  configurations: #[],
  decisions: #[],
};
