// m1spec-artifact: event 0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7/0f75d116-9acc-4bc9-8176-7f7fb7eabb17
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "CartItemRemoved" of the domain language "ShoppingCart". */
const event: EventContract = #{
  id: "0f75d116-9acc-4bc9-8176-7f7fb7eabb17",
  name: "CartItemRemoved",
  language: "0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7",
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
