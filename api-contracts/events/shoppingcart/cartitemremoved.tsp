// m1spec-artifact: event 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/0f75d116-9acc-4bc9-8176-7f7fb7eabb17
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "CartItemRemoved" of the domain language "ShoppingCart". */
const event: EventContract = #{
  id: "0f75d116-9acc-4bc9-8176-7f7fb7eabb17",
  name: "CartItemRemoved",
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
  type: string = "ShoppingCart.CartItemRemoved";
  source: string = "/carts";
  data: EventData;
}

model EventData {
  cartId: string;
  variantReference: string;
}
