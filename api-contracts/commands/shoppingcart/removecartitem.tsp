// m1spec-artifact: command 0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7/412dd18e-ea05-4abf-8ba8-0afb288d8c3e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RemoveCartItem" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "412dd18e-ea05-4abf-8ba8-0afb288d8c3e",
  name: "RemoveCartItem",
  language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
  languageName: "ShoppingCart",
  rest: #{
    enabled: true,
    method: "DELETE",
    url: "/carts/items",
  },
  restDecidedBy: "user",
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
