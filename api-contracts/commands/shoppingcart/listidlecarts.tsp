// m1spec-artifact: command 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/84a86e15-0b99-4892-b62f-1aa2648a7703
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListIdleCarts" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "84a86e15-0b99-4892-b62f-1aa2648a7703",
  name: "ListIdleCarts",
  language: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  languageName: "ShoppingCart",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
};

model input {
  asOf?: utcDateTime;
}

model computed {}

model output {
  carts: ShoppingCart[];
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
