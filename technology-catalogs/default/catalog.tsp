// m1spec-artifact: technologyCatalog 16ce9ff1-e1eb-47fd-9a36-883aabb38cc3
import "../../m1spec/main.tsp";

using M1Spec;

/** The technology catalog "Default": its technologies are the files of technologies/ beside this one. */
const catalog: TechnologyCatalog = #{
  id: "16ce9ff1-e1eb-47fd-9a36-883aabb38cc3",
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
