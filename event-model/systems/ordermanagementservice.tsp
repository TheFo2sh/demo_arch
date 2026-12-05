// m1spec-artifact: systemColumn b938331f-d389-4bcc-9eb0-db49d6c32942
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "OrderManagementService", story by story. */
const system: SystemColumns = #{
  id: "b938331f-d389-4bcc-9eb0-db49d6c32942",
  name: "OrderManagementService",
  stories: #[
    #{
      story: "a6a09cc4-9b27-4bad-80d2-13ab5a2e55cd",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
          id: "3f82318c-9140-4fea-ac41-21290be41c1f",
          name: "CancelOrder",
        },
        #{
          language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
          id: "6720db30-8bc4-4766-9708-ef26f3fdb697",
          name: "ViewCustomerOrders",
        },
      ],
      policies: #[],
      events: #[
        #{
          language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
          id: "b878a293-09ad-4892-a819-8e629edfb07c",
          name: "OrderCanceled",
        },
        #{
          language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
          id: "4cbc1bbf-b0fb-41bc-9723-a9af1da64618",
          name: "OrderPlaced",
        },
        #{
          language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
          id: "86779b50-4b7a-4841-a2c7-d3397d2098c0",
          name: "OrderClosed",
        },
      ],
    },
  ],
};
