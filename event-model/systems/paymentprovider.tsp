// m1spec-artifact: systemColumn 1343d57f-c51f-4e91-8dd9-fc687cc85f4d
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "PaymentProvider", story by story. */
const system: SystemColumns = #{
  id: "1343d57f-c51f-4e91-8dd9-fc687cc85f4d",
  name: "PaymentProvider",
  stories: #[
    #{
      story: "10881f44-38e3-4caf-a09f-ccbb6581ae08",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
          name: "VoidAuthorization",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
          name: "RefundCharge",
        },
      ],
      policies: #[
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "e4071a82-13d9-4cc5-ae1c-a7bc5545aa0f",
          name: "Void canceled authorizations",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "cff374ed-595f-4249-82c6-71b4375df614",
          name: "Pay back requested refunds",
        },
      ],
      events: #[
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "0fd9ffe9-83bc-41c7-b386-ff919ce9781f",
          name: "AuthorizationVoided",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
          name: "ChargeRefunded",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "f5f255f5-16a1-4953-8b8f-52403fff4830",
          name: "RefundDeclined",
        },
      ],
    },
  ],
};
