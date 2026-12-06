// m1spec-artifact: command 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/0a6d7b0f-4908-4318-b29b-72b8b52eac4e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CreateCart" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "0a6d7b0f-4908-4318-b29b-72b8b52eac4e",
  name: "CreateCart",
  language: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  languageName: "ShoppingCart",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/carts",
  },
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
