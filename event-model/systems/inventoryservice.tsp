// m1spec-artifact: systemColumn 99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "InventoryService", story by story. */
const system: SystemColumns = #{
  id: "99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5",
  name: "InventoryService",
  stories: #[
    #{
      story: "10881f44-38e3-4caf-a09f-ccbb6581ae08",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "7d1d580d-ad87-4600-a420-422f5ba91f4b",
          id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          name: "ReleaseStockReservation",
        },
      ],
      policies: #[
        #{
          language: "7d1d580d-ad87-4600-a420-422f5ba91f4b",
          id: "5a00a071-6c5b-4da2-bf78-b21c858ce56e",
          name: "Release reservations for canceled orders",
        },
      ],
      events: #[
        #{
          language: "7d1d580d-ad87-4600-a420-422f5ba91f4b",
          id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
          name: "StockReservationReleased",
        },
      ],
    },
  ],
};
