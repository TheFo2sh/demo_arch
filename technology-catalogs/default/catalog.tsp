// m1spec-artifact: technologyCatalog 73e711c9-aee5-447a-8d4e-79e5be4fd01c
import "../../m1spec/main.tsp";

using M1Spec;

/** The technology catalog "Default": its technologies are the files of technologies/ beside this one. */
const catalog: TechnologyCatalog = #{
  id: "73e711c9-aee5-447a-8d4e-79e5be4fd01c",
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
