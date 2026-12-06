// m1spec-artifact: event 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/4fcf7280-8a9c-4e17-bf1c-c5304aa58aaa
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "CartCreated" of the domain language "ShoppingCart". */
const event: EventContract = #{
  id: "4fcf7280-8a9c-4e17-bf1c-c5304aa58aaa",
  name: "CartCreated",
  language: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  languageName: "ShoppingCart",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "ShoppingCart.CartCreated";
  source: string = "/carts";
  data: EventData;
}

model EventData {
  cart: ShoppingCart;
}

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
