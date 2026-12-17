// m1spec-artifact: command 0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7/c70add8c-051f-4ff0-8d54-9f54e55b153b
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "AddCartItem" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "c70add8c-051f-4ff0-8d54-9f54e55b153b",
  name: "AddCartItem",
  language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
  languageName: "ShoppingCart",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/carts/items",
  },
  restDecidedBy: "user",
};

model input {
  cartId: string;
  item: CartItem;
}

model computed {}

model output {
  cart: ShoppingCart;
}

model `context` {}

model CartItem {
  variantReference: string;
  productTitle: string;
  variantDescription?: string;
  sku?: string;
  unitPrice: int64;
  quantity: int32;
}

model ShoppingCart {
  items: CartItem[];
  currency: string;
  subtotal: int64;
  status: CartStatus;
  customerReference?: string;
  expiresAt?: utcDateTime;
}

enum CartStatus {
  Active: "active",
  Converted: "converted",
  Abandoned: "abandoned",
}
