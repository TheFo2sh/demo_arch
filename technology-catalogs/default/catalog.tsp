// m1spec-artifact: technologyCatalog f8f575cf-63f6-475d-ad47-fc61a6e7ee33
import "../../m1spec/main.tsp";

using M1Spec;

/** The technology catalog "Default": its technologies are the files of technologies/ beside this one. */
const catalog: TechnologyCatalog = #{
  id: "f8f575cf-63f6-475d-ad47-fc61a6e7ee33",
  name: "Default",
  packageManagers: #[
    "nuget",
    "npm",
    "pip",
    "maven",
    "go",
    "terraform",
    "other",
    "cargo",
    "rubyGems",
    "composer",
    "restApi",
  ],
};
