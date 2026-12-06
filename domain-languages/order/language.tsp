// m1spec-artifact: domainLanguage aadddaec-8517-4722-bfec-47f5bb0b1c14
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "Order". */
const domainLanguage: DomainLanguage = #{
  id: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
  name: "Order",
  description: "Recording and managing customer commitments to purchase goods.",
  icon: "/iconify/mdi/clipboard-list-outline.svg",
  color: "#000000",
  workObjects: #[
    #{
      id: "21e58e27-7cc8-4d43-ada6-1438017373f6",
      name: "Order",
      description: "A customer commitment to purchase goods, which the customer can cancel and view by status.",
      icon: "/iconify/mdi/clipboard-list-outline.svg",
    },
    #{
      id: "0c44acd4-9f0f-4f7a-8054-df208f558e96",
      name: "OrderLine",
      description: "A product variant and quantity included as part of an Order.",
      icon: "/iconify/mdi/package-variant-closed.svg",
    },
    #{
      id: "537e4f2e-16bd-4f82-a804-3d71923fa230",
      name: "OrderAddress",
      description: "The delivery address recorded for an Order.",
      icon: "/iconify/mdi/map-marker-outline.svg",
    },
  ],
  actors: #[
    #{
      id: "13320991-ed01-4bc8-9bfc-44fefd2ffe95",
      name: "Customer",
      icon: "/iconify/mdi/account-outline.svg",
      type: "human",
    },
    #{
      id: "b938331f-d389-4bcc-9eb0-db49d6c32942",
      name: "OrderManagementService",
      icon: "/iconify/mdi/clipboard-list-outline.svg",
      type: "internalSystem",
    },
  ],
  commands: #[
    #{
      id: "fd1bc699-f72e-4e12-b2f0-b0958bbeb080",
      name: "PlaceOrder",
      icon: "/iconify/mdi/clipboard-plus-outline.svg",
    },
    #{
      id: "3f82318c-9140-4fea-ac41-21290be41c1f",
      name: "CancelOrder",
      icon: "/iconify/mdi/clipboard-remove-outline.svg",
    },
    #{
      id: "7287d10b-5ccc-4ba9-8ad7-101cc6dfdfe5",
      name: "CloseOrder",
      icon: "/iconify/mdi/clipboard-check-outline.svg",
    },
    #{
      id: "6720db30-8bc4-4766-9708-ef26f3fdb697",
      name: "ViewCustomerOrders",
      icon: "/iconify/mdi/clipboard-list-outline.svg",
      readModel: true,
    },
  ],
  events: #[
    #{
      id: "4cbc1bbf-b0fb-41bc-9723-a9af1da64618",
      name: "OrderPlaced",
      icon: "/iconify/mdi/clipboard-plus-outline.svg",
    },
    #{
      id: "b878a293-09ad-4892-a819-8e629edfb07c",
      name: "OrderCanceled",
      icon: "/iconify/mdi/clipboard-remove-outline.svg",
    },
    #{
      id: "86779b50-4b7a-4841-a2c7-d3397d2098c0",
      name: "OrderClosed",
      icon: "/iconify/mdi/clipboard-check-outline.svg",
    },
  ],
  policies: #[],
  triggers: #[],
  datastores: #[],
  template: #{
    repository: "https://github.com/TheFo2sh/OpenBusinessSpec",
    path: "DomainLanguages/Order",
    templateId: "Order",
    packageId: "M1Spec.DomainLanguages.Order",
    version: "0.0.3",
    commitSha: "f512b0bf73a8a623682a1460e0fb5d1f2dc48138",
    importedAt: "2026-12-05T10:19:02.928Z",
  },
};
