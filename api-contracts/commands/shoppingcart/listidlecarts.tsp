// m1spec-artifact: command 0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7/84a86e15-0b99-4892-b62f-1aa2648a7703
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListIdleCarts" of the domain language "ShoppingCart". */
const command: CommandContract = #{
  id: "84a86e15-0b99-4892-b62f-1aa2648a7703",
  name: "ListIdleCarts",
  language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
  languageName: "ShoppingCart",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
  restDecidedBy: "user",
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
