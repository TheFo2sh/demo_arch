// m1spec-artifact: event 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/9dac36f2-c561-4c76-9b1f-450b837b68dd
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "CartItemAdded" of the domain language "ShoppingCart". */
const event: EventContract = #{
  id: "9dac36f2-c561-4c76-9b1f-450b837b68dd",
  name: "CartItemAdded",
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
  type: string = "ShoppingCart.CartItemAdded";
  source: string = "/carts";
  data: EventData;
}

model EventData {
  cartId: string;
  item: CartItem;
}

model CartItem {
  variantReference: string;
  productTitle: string;
  variantDescription?: string;
  sku?: string;
  unitPrice: int64;
  quantity: int32;
}
