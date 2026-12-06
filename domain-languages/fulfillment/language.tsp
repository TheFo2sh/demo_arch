// m1spec-artifact: domainLanguage 948e685f-70b3-440d-a72a-203aec7f5e82
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "Fulfillment". */
const domainLanguage: DomainLanguage = #{
  id: "948e685f-70b3-440d-a72a-203aec7f5e82",
  name: "Fulfillment",
  description: "Preparing, shipping, and delivering items from customer orders.",
  icon: "/iconify/mdi/truck-delivery-outline.svg",
  color: "#000000",
  workObjects: #[
    #{
      id: "8bada9b5-2643-40b9-b887-56059b777614",
      name: "Fulfillment",
      description: "The preparation and delivery of items from a customer order.",
      icon: "/iconify/mdi/truck-delivery-outline.svg",
    },
    #{
      id: "4cde87dc-238e-4df6-9d69-5f214849dc28",
      name: "FulfillmentLine",
      description: "A quantity from an order line included in a Fulfillment.",
      icon: "/iconify/mdi/package-variant-closed.svg",
    },
  ],
  actors: #[
    #{
      id: "f16826c2-b7ca-4ab3-8080-8a79fc9b2d74",
      name: "WarehouseOperator",
      icon: "/iconify/mdi/account-hard-hat-outline.svg",
      type: "human",
    },
    #{
      id: "84b778d9-6610-4e8f-9f90-00fea5531fe4",
      name: "FulfillmentService",
      icon: "/iconify/mdi/truck-delivery-outline.svg",
      type: "internalSystem",
    },
    #{
      id: "bd60ee91-2cd5-43f4-95a1-5dd5036b598d",
      name: "DeliveryCarrier",
      icon: "/iconify/mdi/truck-fast-outline.svg",
      type: "externalSystem",
    },
  ],
  commands: #[
    #{
      id: "692a904b-b456-40ad-8461-70ce747a5ff6",
      name: "CreateFulfillment",
      icon: "/iconify/mdi/truck-plus-outline.svg",
    },
    #{
      id: "6823e546-a0a4-43e0-949b-9c6e03ca2419",
      name: "ShipFulfillment",
      icon: "/iconify/mdi/truck-check-outline.svg",
    },
    #{
      id: "d4fc0a86-443e-4032-a4a2-097a864198d7",
      name: "MarkFulfillmentDelivered",
      icon: "/iconify/mdi/package-check.svg",
    },
    #{
      id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
      name: "CancelFulfillment",
      icon: "/iconify/mdi/truck-remove-outline.svg",
    },
    #{
      id: "8665cca6-bead-4fee-b98e-4bdb95101c3a",
      name: "ListFulfillmentsToShip",
      icon: "/iconify/mdi/clipboard-list-outline.svg",
      readModel: true,
    },
  ],
  events: #[
    #{
      id: "8a982fa7-c17c-41c3-934c-160e5fe8f619",
      name: "FulfillmentCreated",
      icon: "/iconify/mdi/truck-plus-outline.svg",
    },
    #{
      id: "ca251c73-588b-464e-97a0-9171b70d0d28",
      name: "FulfillmentShipped",
      icon: "/iconify/mdi/truck-check-outline.svg",
    },
    #{
      id: "86f64413-8e88-4d8e-b5c6-808a0d1a8207",
      name: "FulfillmentDelivered",
      icon: "/iconify/mdi/package-check.svg",
    },
    #{
      id: "c9f2915d-f340-4e0c-9e63-731bdae7c6fb",
      name: "FulfillmentCanceled",
      icon: "/iconify/mdi/truck-remove-outline.svg",
    },
  ],
  policies: #[
    #{
      id: "933a6a0d-37f3-457d-9c1a-8989e14f826d",
      name: "Cancel fulfillment for canceled orders",
      icon: "/iconify/mdi/gavel.svg",
    },
  ],
  triggers: #[],
  datastores: #[],
  template: #{
    repository: "https://github.com/TheFo2sh/OpenBusinessSpec",
    path: "DomainLanguages/Fulfillment",
    templateId: "Fulfillment",
    packageId: "M1Spec.DomainLanguages.Fulfillment",
    version: "0.0.3",
    commitSha: "f512b0bf73a8a623682a1460e0fb5d1f2dc48138",
    importedAt: "2026-12-05T10:19:03.1Z",
  },
};
