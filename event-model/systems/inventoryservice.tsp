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
    #{
      story: "a67ae869-97ff-4a40-a025-13a8da43f7cb",
      storyName: "Shop and fill a cart",
      commands: #[
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "51a18650-4d06-4c10-be53-a1945a2082cf",
          name: "ReserveStock",
        },
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          name: "ReleaseStockReservation",
        },
      ],
      policies: #[
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "06a1e287-63dd-4d37-a00d-b619da168af3",
          name: "Reserve stock for cart items",
        },
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "d92941f2-e633-4506-be60-0a4423106b74",
          name: "Release stock for abandoned carts",
        },
      ],
      events: #[
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "fcdbe63d-2966-4617-80f4-b75897c32ac5",
          name: "StockReserved",
        },
        #{
          language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
          id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
          name: "StockReservationReleased",
        },
      ],
    },
  ],
};
