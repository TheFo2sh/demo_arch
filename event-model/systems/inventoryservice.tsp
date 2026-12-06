// m1spec-artifact: systemColumn 99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "InventoryService", story by story. */
const system: SystemColumns = #{
  id: "99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5",
  name: "InventoryService",
  stories: #[
    #{
      story: "4f8fa57e-cdfd-4769-b80e-86c83174432e",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          name: "ReleaseStockReservation",
        },
      ],
      policies: #[
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "5a00a071-6c5b-4da2-bf78-b21c858ce56e",
          name: "Release reservations for canceled orders",
        },
      ],
      events: #[
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
          name: "StockReservationReleased",
        },
      ],
    },
  ],
};
