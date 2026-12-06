// m1spec-artifact: command 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/c70add8c-051f-4ff0-8d54-9f54e55b153b
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "AddCartItem" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "c70add8c-051f-4ff0-8d54-9f54e55b153b",
  name: "AddCartItem",
  language: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  languageName: "ShoppingCart",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/carts/items",
  },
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
