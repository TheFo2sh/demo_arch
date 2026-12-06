// m1spec-artifact: command 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/412dd18e-ea05-4abf-8ba8-0afb288d8c3e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RemoveCartItem" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "412dd18e-ea05-4abf-8ba8-0afb288d8c3e",
  name: "RemoveCartItem",
  language: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  languageName: "ShoppingCart",
  rest: #{
    enabled: true,
    method: "DELETE",
    url: "/carts/items",
  },
};

model input {
  cartId: string;
  variantReference: string;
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
