// m1spec-artifact: systemColumn 84b778d9-6610-4e8f-9f90-00fea5531fe4
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "FulfillmentService", story by story. */
const system: SystemColumns = #{
  id: "84b778d9-6610-4e8f-9f90-00fea5531fe4",
  name: "FulfillmentService",
  stories: #[
    #{
      story: "4f8fa57e-cdfd-4769-b80e-86c83174432e",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "948e685f-70b3-440d-a72a-203aec7f5e82",
          id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
          name: "CancelFulfillment",
        },
      ],
      policies: #[
        #{
          language: "948e685f-70b3-440d-a72a-203aec7f5e82",
          id: "933a6a0d-37f3-457d-9c1a-8989e14f826d",
          name: "Cancel fulfillment for canceled orders",
        },
      ],
      events: #[
        #{
          language: "948e685f-70b3-440d-a72a-203aec7f5e82",
          id: "c9f2915d-f340-4e0c-9e63-731bdae7c6fb",
          name: "FulfillmentCanceled",
        },
      ],
    },
  ],
};
