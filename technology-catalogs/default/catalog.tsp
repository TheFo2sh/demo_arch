// m1spec-artifact: technologyCatalog dc70f057-bf89-437f-801f-b5cb5b89f572
import "../../m1spec/main.tsp";

using M1Spec;

/** The technology catalog "Default": its technologies are the files of technologies/ beside this one. */
const catalog: TechnologyCatalog = #{
  id: "dc70f057-bf89-437f-801f-b5cb5b89f572",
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
