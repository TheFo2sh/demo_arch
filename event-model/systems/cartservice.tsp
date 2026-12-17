// m1spec-artifact: systemColumn 83ba0e9b-1470-4766-9d78-b228fc9b78f4
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "CartService", story by story. */
const system: SystemColumns = #{
  id: "83ba0e9b-1470-4766-9d78-b228fc9b78f4",
  name: "CartService",
  stories: #[
    #{
      story: "7a061546-c5b9-4d20-ab35-5da3940b62bc",
      storyName: "Shop and fill a cart",
      commands: #[
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "0a6d7b0f-4908-4318-b29b-72b8b52eac4e",
          name: "CreateCart",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "c70add8c-051f-4ff0-8d54-9f54e55b153b",
          name: "AddCartItem",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "4a8473f6-2da0-42ab-99ed-2dafc66119a7",
          name: "ChangeCartItemQuantity",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "412dd18e-ea05-4abf-8ba8-0afb288d8c3e",
          name: "RemoveCartItem",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "56cb61a2-5fcf-40a5-9cfd-c0f5cb4df24d",
          name: "AbandonCart",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "2ff1fd2c-718b-472a-892d-d6adc5b178e7",
          name: "ViewCart",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "84a86e15-0b99-4892-b62f-1aa2648a7703",
          name: "ListIdleCarts",
        },
      ],
      policies: #[],
      events: #[
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "4fcf7280-8a9c-4e17-bf1c-c5304aa58aaa",
          name: "CartCreated",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "9dac36f2-c561-4c76-9b1f-450b837b68dd",
          name: "CartItemAdded",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "7a6d129b-3510-454d-ace6-92a5e54f80cd",
          name: "CartItemQuantityChanged",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "0f75d116-9acc-4bc9-8176-7f7fb7eabb17",
          name: "CartItemRemoved",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "ae6770c5-f955-46e6-b8e7-53c33eafb407",
          name: "CartAbandoned",
        },
      ],
    },
    #{
      story: "fb8ab954-a047-4953-9714-ad4445ddd10b",
      storyName: "Shop and fill a cart2",
      commands: #[
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "0a6d7b0f-4908-4318-b29b-72b8b52eac4e",
          name: "CreateCart",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "c70add8c-051f-4ff0-8d54-9f54e55b153b",
          name: "AddCartItem",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "4a8473f6-2da0-42ab-99ed-2dafc66119a7",
          name: "ChangeCartItemQuantity",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "412dd18e-ea05-4abf-8ba8-0afb288d8c3e",
          name: "RemoveCartItem",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "56cb61a2-5fcf-40a5-9cfd-c0f5cb4df24d",
          name: "AbandonCart",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "2ff1fd2c-718b-472a-892d-d6adc5b178e7",
          name: "ViewCart",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "84a86e15-0b99-4892-b62f-1aa2648a7703",
          name: "ListIdleCarts",
        },
      ],
      policies: #[],
      events: #[
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "4fcf7280-8a9c-4e17-bf1c-c5304aa58aaa",
          name: "CartCreated",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "9dac36f2-c561-4c76-9b1f-450b837b68dd",
          name: "CartItemAdded",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "7a6d129b-3510-454d-ace6-92a5e54f80cd",
          name: "CartItemQuantityChanged",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "0f75d116-9acc-4bc9-8176-7f7fb7eabb17",
          name: "CartItemRemoved",
        },
        #{
          language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
          id: "ae6770c5-f955-46e6-b8e7-53c33eafb407",
          name: "CartAbandoned",
        },
      ],
    },
  ],
};
