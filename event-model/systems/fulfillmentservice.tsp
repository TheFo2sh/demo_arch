// m1spec-artifact: systemColumn 84b778d9-6610-4e8f-9f90-00fea5531fe4
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "FulfillmentService", story by story. */
const system: SystemColumns = #{
  id: "84b778d9-6610-4e8f-9f90-00fea5531fe4",
  name: "FulfillmentService",
  stories: #[
    #{
      story: "7884b18d-2de1-4b76-9722-c8622ef915dc",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "2516ebaa-2109-4646-b1cc-a0e2941e2509",
          id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
          name: "CancelFulfillment",
        },
      ],
      policies: #[
        #{
          language: "2516ebaa-2109-4646-b1cc-a0e2941e2509",
          id: "933a6a0d-37f3-457d-9c1a-8989e14f826d",
          name: "Cancel fulfillment for canceled orders",
        },
      ],
      events: #[
        #{
          language: "2516ebaa-2109-4646-b1cc-a0e2941e2509",
          id: "c9f2915d-f340-4e0c-9e63-731bdae7c6fb",
          name: "FulfillmentCanceled",
        },
      ],
    },
  ],
};
