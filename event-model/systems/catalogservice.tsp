// m1spec-artifact: systemColumn 600ced7f-3b42-48e0-a455-a4d1f594355f
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "CatalogService", story by story. */
const system: SystemColumns = #{
  id: "600ced7f-3b42-48e0-a455-a4d1f594355f",
  name: "CatalogService",
  stories: #[
    #{
      story: "a67ae869-97ff-4a40-a025-13a8da43f7cb",
      storyName: "Shop and fill a cart",
      commands: #[
        #{
          language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
          id: "62f9e8a8-ac8f-46a8-b85f-878aa47e6f56",
          name: "ListPublishedProducts",
        },
      ],
      policies: #[],
      events: #[
        #{
          language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
          id: "28b8c2af-d1f5-446a-833e-f9ceef98e2ce",
          name: "ProductPublished",
        },
        #{
          language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
          id: "2ccb7b86-1f5c-44bc-8986-0ac84a51e2fe",
          name: "ProductUpdated",
        },
        #{
          language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
          id: "71778b74-0088-4d78-ad05-bdccc7547a94",
          name: "ProductArchived",
        },
      ],
    },
  ],
};
