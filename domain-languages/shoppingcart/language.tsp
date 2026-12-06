// m1spec-artifact: domainLanguage 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "ShoppingCart". */
const domainLanguage: DomainLanguage = #{
  id: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  name: "ShoppingCart",
  description: "Managing a shopper's selected items before checkout.",
  icon: "/iconify/mdi/cart-outline.svg",
  color: "#FF9800",
  workObjects: #[
    #{
      id: "24667bd8-6315-4b4a-952f-da962a59924c",
      name: "ShoppingCart",
      icon: "/iconify/mdi/cart-outline.svg",
    },
    #{
      id: "0f1f1171-d1d7-442b-9fad-8094415d99a2",
      name: "CartItem",
      icon: "/iconify/mdi/cart-plus.svg",
    },
  ],
  actors: #[
    #{
      id: "88ddb6bd-8ce2-4877-bd31-ce2033d471a7",
      name: "Shopper",
      icon: "/iconify/mdi/account-outline.svg",
      type: "human",
    },
    #{
      id: "83ba0e9b-1470-4766-9d78-b228fc9b78f4",
      name: "CartService",
      icon: "/iconify/mdi/cart-check.svg",
      type: "internalSystem",
    },
  ],
  commands: #[
    #{
      id: "0a6d7b0f-4908-4318-b29b-72b8b52eac4e",
      name: "CreateCart",
      icon: "/iconify/mdi/cart-plus.svg",
    },
    #{
      id: "c70add8c-051f-4ff0-8d54-9f54e55b153b",
      name: "AddCartItem",
      icon: "/iconify/mdi-cart-arrow-down.svg",
    },
    #{
      id: "4a8473f6-2da0-42ab-99ed-2dafc66119a7",
      name: "ChangeCartItemQuantity",
      icon: "/iconify/mdi-cart-edit.svg",
    },
    #{
      id: "412dd18e-ea05-4abf-8ba8-0afb288d8c3e",
      name: "RemoveCartItem",
      icon: "/iconify/mdi-cart-remove.svg",
    },
    #{
      id: "56cb61a2-5fcf-40a5-9cfd-c0f5cb4df24d",
      name: "AbandonCart",
      icon: "/iconify/mdi-cart-off.svg",
    },
    #{
      id: "2ff1fd2c-718b-472a-892d-d6adc5b178e7",
      name: "ViewCart",
      icon: "/iconify/mdi/cart-outline.svg",
      readModel: true,
    },
    #{
      id: "84a86e15-0b99-4892-b62f-1aa2648a7703",
      name: "ListIdleCarts",
      icon: "/iconify/mdi/cart-clock.svg",
      readModel: true,
    },
  ],
  events: #[
    #{
      id: "4fcf7280-8a9c-4e17-bf1c-c5304aa58aaa",
      name: "CartCreated",
      icon: "/iconify/mdi/cart-plus.svg",
    },
    #{
      id: "9dac36f2-c561-4c76-9b1f-450b837b68dd",
      name: "CartItemAdded",
      icon: "/iconify/mdi/cart-arrow-down.svg",
    },
    #{
      id: "7a6d129b-3510-454d-ace6-92a5e54f80cd",
      name: "CartItemQuantityChanged",
      icon: "/iconify/mdi/cart-edit.svg",
    },
    #{
      id: "0f75d116-9acc-4bc9-8176-7f7fb7eabb17",
      name: "CartItemRemoved",
      icon: "/iconify/mdi/cart-remove.svg",
    },
    #{
      id: "ae6770c5-f955-46e6-b8e7-53c33eafb407",
      name: "CartAbandoned",
      icon: "/iconify/mdi/cart-off.svg",
    },
  ],
  policies: #[],
  triggers: #[
    #{
      id: "ca999342-e542-4ea1-adfa-0d266c67e4b8",
      name: "TimeTrigger",
      description: "Fires on a schedule.",
      icon: "/iconify/mdi/clock-outline.svg",
    },
  ],
  datastores: #[],
  template: #{
    repository: "https://github.com/TheFo2sh/OpenBusinessSpec",
    path: "DomainLanguages/ShoppingCart",
    templateId: "ShoppingCart",
    packageId: "M1Spec.DomainLanguages.ShoppingCart",
    version: "0.0.3",
    commitSha: "f512b0bf73a8a623682a1460e0fb5d1f2dc48138",
    importedAt: "2026-12-06T13:23:23.539Z",
  },
};
