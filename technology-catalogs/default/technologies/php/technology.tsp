// m1spec-artifact: technology f8f575cf-63f6-475d-ad47-fc61a6e7ee33/cee3ce1b-15ac-4683-8000-b39974543d83
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "PHP" of the catalog "Default": its texts are the files beside this one. */
const technology: Technology = #{
  id: "cee3ce1b-15ac-4683-8000-b39974543d83",
  catalog: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  catalogName: "Default",
  name: "PHP",
  description: "description.md",
  vendor: "The PHP Group",
  url: "https://www.php.net/",
  icon: "/iconify/material-symbols/php.svg",
  classification: #{
    types: #[
      "library",
    ],
    hosts: #[],
    decidedBy: "user",
  },
  usageGuides: #[
    #{
      packageManager: "other",
      package: "library/php",
      file: "guides/other--library-php.md",
    },
  ],
  configurations: #[],
  decisions: #[],
};
