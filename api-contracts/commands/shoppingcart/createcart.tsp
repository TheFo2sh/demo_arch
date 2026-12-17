// m1spec-artifact: command 0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7/0a6d7b0f-4908-4318-b29b-72b8b52eac4e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CreateCart" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "0a6d7b0f-4908-4318-b29b-72b8b52eac4e",
  name: "CreateCart",
  language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
  languageName: "ShoppingCart",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/carts",
  },
  restDecidedBy: "user",
};

model input {
  currency: string;
  customerReference?: string;
}

model computed {}

model output {
  cart: ShoppingCart;
}

model `context` {}

model ShoppingCart {
  items: CartItem[];
  currency: string;
  subtotal: int64;
  status: CartStatus;
  customerReference?: string;
  expiresAt?: utcDateTime;
}

model CartItem {
  variantReference: string;
  productTitle: string;
  variantDescription?: string;
  sku?: string;
  unitPrice: int64;
  quantity: int32;
}

enum CartStatus {
  Active: "active",
  Converted: "converted",
  Abandoned: "abandoned",
}
