// m1spec-artifact: systemColumn 99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "InventoryService", story by story. */
const system: SystemColumns = #{
  id: "99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5",
  name: "InventoryService",
  stories: #[
    #{
      story: "0d515faa-9f4a-4f8c-867e-8b2238998012",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          name: "ReleaseStockReservation",
        },
      ],
      policies: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "5a00a071-6c5b-4da2-bf78-b21c858ce56e",
          name: "Release reservations for canceled orders",
        },
      ],
      events: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
          name: "StockReservationReleased",
        },
      ],
    },
    #{
      story: "7a061546-c5b9-4d20-ab35-5da3940b62bc",
      storyName: "Shop and fill a cart",
      commands: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "51a18650-4d06-4c10-be53-a1945a2082cf",
          name: "ReserveStock",
        },
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          name: "ReleaseStockReservation",
        },
      ],
      policies: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "06a1e287-63dd-4d37-a00d-b619da168af3",
          name: "Reserve stock for cart items",
        },
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "d92941f2-e633-4506-be60-0a4423106b74",
          name: "Release stock for abandoned carts",
        },
      ],
      events: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "fcdbe63d-2966-4617-80f4-b75897c32ac5",
          name: "StockReserved",
        },
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
          name: "StockReservationReleased",
        },
      ],
    },
    #{
      story: "fb8ab954-a047-4953-9714-ad4445ddd10b",
      storyName: "Shop and fill a cart2",
      commands: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "51a18650-4d06-4c10-be53-a1945a2082cf",
          name: "ReserveStock",
        },
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          name: "ReleaseStockReservation",
        },
      ],
      policies: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "06a1e287-63dd-4d37-a00d-b619da168af3",
          name: "Reserve stock for cart items",
        },
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "d92941f2-e633-4506-be60-0a4423106b74",
          name: "Release stock for abandoned carts",
        },
      ],
      events: #[
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "fcdbe63d-2966-4617-80f4-b75897c32ac5",
          name: "StockReserved",
        },
        #{
          language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
          id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
          name: "StockReservationReleased",
        },
      ],
    },
  ],
};
