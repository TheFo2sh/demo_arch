// m1spec-artifact: domainLanguage eaf78607-64e9-43fc-b24a-3f9a5fc160ed
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "Catalog". */
const domainLanguage: DomainLanguage = #{
  id: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
  name: "Catalog",
  description: "Managing products, variants, and the product information offered for sale.",
  icon: "/iconify/mdi/tag-multiple-outline.svg",
  color: "#4CAF50",
  workObjects: #[
    #{
      id: "01adf4ad-bc5b-42ea-a69f-9375b91fa1bb",
      name: "Product",
      icon: "/iconify/mdi/tag-outline.svg",
    },
    #{
      id: "00a75255-daeb-4e1b-a26f-cfb7afc5763b",
      name: "ProductVariant",
      icon: "/iconify/mdi/tag-multiple-outline.svg",
    },
    #{
      id: "65c785bf-8ea9-4c2d-848d-7083904c1152",
      name: "ProductPrice",
      icon: "/iconify/mdi/cash-multiple.svg",
    },
    #{
      id: "4ba7e7c1-290c-48b1-a416-235026a93ca5",
      name: "VariantOption",
      icon: "/iconify/mdi/format-list-bulleted-type.svg",
    },
  ],
  actors: #[
    #{
      id: "b6dd7c7f-8ad3-451b-91a6-b04982d3d7ee",
      name: "ProductEditor",
      icon: "/iconify/mdi/account-edit-outline.svg",
      type: "human",
    },
    #{
      id: "600ced7f-3b42-48e0-a455-a4d1f594355f",
      name: "CatalogService",
      icon: "/iconify/mdi/database-cog-outline.svg",
      type: "internalSystem",
    },
  ],
  commands: #[
    #{
      id: "2476e517-7ab1-4885-954d-b547841cce5e",
      name: "CreateProduct",
      icon: "/iconify/mdi/tag-plus-outline.svg",
    },
    #{
      id: "a23f1eae-5c65-4fe1-906a-5a721e598d47",
      name: "UpdateProduct",
      icon: "/iconify/mdi/tag-edit-outline.svg",
    },
    #{
      id: "af904420-9195-4ab2-9cda-a55e1d22ec8c",
      name: "PublishProduct",
      icon: "/iconify/mdi/eye-check-outline.svg",
    },
    #{
      id: "2793eee1-d4e9-4158-842c-9c2c69a7f1a2",
      name: "ArchiveProduct",
      icon: "/iconify/mdi/archive-outline.svg",
    },
    #{
      id: "62f9e8a8-ac8f-46a8-b85f-878aa47e6f56",
      name: "ListPublishedProducts",
      icon: "/iconify/mdi/tag-multiple-outline.svg",
      readModel: true,
    },
  ],
  events: #[
    #{
      id: "afa4ad34-7187-453b-a1b5-082fb3ef9f8a",
      name: "ProductCreated",
      icon: "/iconify/mdi/tag-plus-outline.svg",
    },
    #{
      id: "2ccb7b86-1f5c-44bc-8986-0ac84a51e2fe",
      name: "ProductUpdated",
      icon: "/iconify/mdi/tag-edit-outline.svg",
    },
    #{
      id: "28b8c2af-d1f5-446a-833e-f9ceef98e2ce",
      name: "ProductPublished",
      icon: "/iconify/mdi/eye-check-outline.svg",
    },
    #{
      id: "71778b74-0088-4d78-ad05-bdccc7547a94",
      name: "ProductArchived",
      icon: "/iconify/mdi/archive-outline.svg",
    },
  ],
  policies: #[],
  triggers: #[
    #{
      id: "66e7ea78-ee88-4257-b465-ac08c112b5d9",
      name: "TimeTrigger",
      icon: "/iconify/mdi/clock-outline.svg",
    },
  ],
  datastores: #[],
  template: #{
    repository: "https://github.com/TheFo2sh/OpenBusinessSpec",
    path: "DomainLanguages/Catalog",
    templateId: "Catalog",
    packageId: "M1Spec.DomainLanguages.Catalog",
    version: "0.0.3",
    commitSha: "f512b0bf73a8a623682a1460e0fb5d1f2dc48138",
    importedAt: "2026-12-06T13:23:25.963Z",
  },
};
