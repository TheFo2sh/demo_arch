// m1spec-artifact: domainLanguage 58e86a4f-1e01-4490-82d6-a051309d4335
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "Default test Language". */
const domainLanguage: DomainLanguage = #{
  id: "58e86a4f-1e01-4490-82d6-a051309d4335",
  name: "Default test Language",
  color: "#000000",
  workObjects: #[
    #{
      id: "c12a4a55-7ad3-441c-8aa2-625daf0ac93e",
      name: "Product",
      description: "A physical or digital item that can be bought, sold, or managed within the system",
      icon: "/iconify/mdi/package-variant.svg",
    },
    #{
      id: "db7f802e-ba1f-4a23-889e-b64d742c18e0",
      name: "Order",
      description: "A formal request to purchase one or more products, tracked through its lifecycle",
      icon: "/iconify/mdi/clipboard-list.svg",
    },
    #{
      id: "f3c2652e-ec3f-46eb-8bab-103565ac98d8",
      name: "Invoice",
      description: "A financial document issued to a customer detailing amounts owed for products or services",
      icon: "/iconify/mdi/file-document.svg",
    },
    #{
      id: "8b5a5e43-7d4a-4c90-af48-8b7231817845",
      name: "Payment",
      description: "A monetary transaction that settles all or part of an outstanding invoice",
      icon: "/iconify/mdi/credit-card.svg",
    },
    #{
      id: "6c918ca3-95dd-43b8-8fc3-c1835b993b26",
      name: "Inventory",
      description: "The current stock levels and location of all products held by the organisation",
      icon: "/iconify/mdi/warehouse.svg",
    },
  ],
  actors: #[
    #{
      id: "4adb020f-00a1-4c51-b2a3-9bceaa9a434b",
      name: "Customer",
      description: "End user who browses, orders, and tracks purchases through the system",
      icon: "/iconify/mdi/account.svg",
      type: "human",
    },
    #{
      id: "e8490384-4f12-4089-91df-f94d04145ced",
      name: "Administrator",
      description: "Internal user with elevated privileges to manage configuration and override business rules",
      icon: "/iconify/mdi/shield-account.svg",
      type: "human",
    },
    #{
      id: "8de2b04e-48a3-488d-818b-75117771f69a",
      name: "System",
      description: "Automated process that executes scheduled tasks and reacts to domain events without human input",
      icon: "/iconify/mdi/cog.svg",
      type: "internalSystem",
    },
    #{
      id: "1b1a06a0-e2d3-4062-b04d-d1340e1aef45",
      name: "Dynamics System",
      description: "Microsoft Dynamics CRM system that manages customer data and processes business transactions",
      icon: "/iconify/streamline-logos/microsoft-dynamics-logo-solid.svg",
      type: "internalSystem",
    },
    #{
      id: "d6126191-c550-41bc-851d-b62ffe861b79",
      name: "Mobile app",
      description: "A mobile application that allows customers to browse products, place orders, and track deliveries from their smartphones",
      icon: "/iconify/carbon/application-mobile.svg",
      type: "internalSystem",
    },
    #{
      id: "a4686631-d978-4720-8fb5-743f8110ed73",
      name: "Support Agent",
      description: "Internal staff member who assists customers and resolves issues on their behalf",
      icon: "/iconify/mdi/headset.svg",
      type: "human",
    },
    #{
      id: "fda36cba-54c7-4e4f-9d31-1003735b9765",
      name: "Manager",
      description: "Business stakeholder who reviews reports, approves exceptions, and sets operational policies",
      icon: "/iconify/mdi/account-tie.svg",
      type: "human",
    },
  ],
  commands: #[],
  events: #[
    #{
      id: "34688cf5-703c-4b3f-a724-71c9190dc4cb",
      name: "Order Placed",
      description: "A new order has been successfully submitted and is awaiting fulfilment",
      icon: "/iconify/mdi/cart-check.svg",
    },
    #{
      id: "129f9ce2-ca29-4ebe-8bff-0bb12473225b",
      name: "Order Cancelled",
      description: "An existing order has been voided and no further processing will occur",
      icon: "/iconify/mdi/cart-remove.svg",
    },
    #{
      id: "07c1c468-ca99-44c1-b8a3-b343c99f85eb",
      name: "Payment Processed",
      description: "A financial transaction has been completed and funds have been captured",
      icon: "/iconify/mdi/cash.svg",
    },
    #{
      id: "760e8c7c-b2c0-475a-a193-763da81ac751",
      name: "Stock Updated",
      description: "Inventory levels for one or more products have changed",
      icon: "/iconify/mdi/package-variant-closed-check.svg",
    },
    #{
      id: "79db38f2-5139-4feb-8533-01fab1646dca",
      name: "Account Registered",
      description: "A new customer account has been created and is ready for use",
      icon: "/iconify/mdi/account-check.svg",
    },
    #{
      id: "a2d9e714-2b8f-4fd5-9114-1c456885445a",
      name: "Request Approved",
      description: "A pending action requiring authorisation has been granted and will now proceed",
      icon: "/iconify/mdi/check-decagram.svg",
    },
    #{
      id: "0154616a-8168-4cdd-be25-95045b7240be",
      name: "Refund Issued",
      description: "Funds have been returned to the customer and the associated payment has been marked as refunded",
      icon: "/iconify/mdi/cash-minus.svg",
    },
  ],
  policies: #[
    #{
      id: "3573152d-e710-442e-aa2a-4638ff8c1c94",
      name: "Order Validation Policy",
      description: "An order may only be confirmed when all requested products are in stock and payment authorisation succeeds",
      icon: "/iconify/mdi/shield-check.svg",
    },
    #{
      id: "d5e2f52a-e31e-4a4f-9d19-e28ce2f49d08",
      name: "Payment Authorization Policy",
      description: "Payments above a configurable threshold require a secondary verification step before capture",
      icon: "/iconify/mdi/lock-check.svg",
    },
    #{
      id: "e2d53dbf-5e44-416e-b21f-e678f2d74dd1",
      name: "Low Stock Alert Policy",
      description: "When inventory for any product falls below its reorder threshold, a replenishment command is automatically triggered",
      icon: "/iconify/mdi/alert-circle.svg",
    },
    #{
      id: "c8b89f17-2f29-4aec-ae6a-92e0bdf43407",
      name: "Refund Eligibility Policy",
      description: "Refunds may only be issued within 30 days of the original payment and only for orders that have been fully delivered",
      icon: "/iconify/mdi/cash-refund.svg",
    },
    #{
      id: "979fb066-c8ab-4b3f-8c86-b5c2d871b97b",
      name: "Discount Application Policy",
      description: "Promotional discounts are applied automatically when a customer's basket meets the qualifying criteria defined in the active campaign",
      icon: "/iconify/mdi/tag-multiple.svg",
    },
  ],
  triggers: #[
    #{
      id: "067e136f-46cc-47ed-a1c8-484e4ad4d024",
      name: "TimeTrigger",
      icon: "/iconify/mdi/clock-outline.svg",
    },
  ],
  datastores: #[],
};
