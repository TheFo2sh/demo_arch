// m1spec-artifact: systemColumn 84b778d9-6610-4e8f-9f90-00fea5531fe4
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "FulfillmentService", story by story. */
const system: SystemColumns = #{
  id: "84b778d9-6610-4e8f-9f90-00fea5531fe4",
  name: "FulfillmentService",
  stories: #[
    #{
      story: "10881f44-38e3-4caf-a09f-ccbb6581ae08",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
          id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
          name: "CancelFulfillment",
        },
      ],
      policies: #[
        #{
          language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
          id: "933a6a0d-37f3-457d-9c1a-8989e14f826d",
          name: "Cancel fulfillment for canceled orders",
        },
      ],
      events: #[
        #{
          language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
          id: "c9f2915d-f340-4e0c-9e63-731bdae7c6fb",
          name: "FulfillmentCanceled",
        },
      ],
    },
  ],
};
