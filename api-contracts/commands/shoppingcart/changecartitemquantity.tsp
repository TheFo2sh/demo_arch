// m1spec-artifact: command 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/4a8473f6-2da0-42ab-99ed-2dafc66119a7
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ChangeCartItemQuantity" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "4a8473f6-2da0-42ab-99ed-2dafc66119a7",
  name: "ChangeCartItemQuantity",
  language: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  languageName: "ShoppingCart",
  rest: #{
    enabled: true,
    method: "PATCH",
    url: "/carts/items/quantity",
  },
};

model input {
  cartId: string;
  variantReference: string;
  quantity: int32;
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
