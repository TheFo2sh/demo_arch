// m1spec-artifact: systemColumn 600ced7f-3b42-48e0-a455-a4d1f594355f
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "CatalogService", story by story. */
const system: SystemColumns = #{
  id: "600ced7f-3b42-48e0-a455-a4d1f594355f",
  name: "CatalogService",
  stories: #[
    #{
      story: "7a061546-c5b9-4d20-ab35-5da3940b62bc",
      storyName: "Shop and fill a cart",
      commands: #[
        #{
          language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
          id: "62f9e8a8-ac8f-46a8-b85f-878aa47e6f56",
          name: "ListPublishedProducts",
        },
      ],
      policies: #[],
      events: #[
        #{
          language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
          id: "28b8c2af-d1f5-446a-833e-f9ceef98e2ce",
          name: "ProductPublished",
        },
        #{
          language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
          id: "2ccb7b86-1f5c-44bc-8986-0ac84a51e2fe",
          name: "ProductUpdated",
        },
        #{
          language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
          id: "71778b74-0088-4d78-ad05-bdccc7547a94",
          name: "ProductArchived",
        },
      ],
    },
    #{
      story: "fb8ab954-a047-4953-9714-ad4445ddd10b",
      storyName: "Shop and fill a cart2",
      commands: #[
        #{
          language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
          id: "62f9e8a8-ac8f-46a8-b85f-878aa47e6f56",
          name: "ListPublishedProducts",
        },
      ],
      policies: #[],
      events: #[
        #{
          language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
          id: "28b8c2af-d1f5-446a-833e-f9ceef98e2ce",
          name: "ProductPublished",
        },
        #{
          language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
          id: "2ccb7b86-1f5c-44bc-8986-0ac84a51e2fe",
          name: "ProductUpdated",
        },
        #{
          language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
          id: "71778b74-0088-4d78-ad05-bdccc7547a94",
          name: "ProductArchived",
        },
      ],
    },
  ],
};
