// m1spec-artifact: command 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/2ff1fd2c-718b-472a-892d-d6adc5b178e7
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewCart" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "2ff1fd2c-718b-472a-892d-d6adc5b178e7",
  name: "ViewCart",
  language: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  languageName: "ShoppingCart",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/carts/{cartId}",
  },
};

model input {
  cartId: string;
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
