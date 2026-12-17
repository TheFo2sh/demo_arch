// m1spec-artifact: event 0843c8a3-9cd6-4ad3-a8f1-b3f577d6f9e7/ae6770c5-f955-46e6-b8e7-53c33eafb407
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "CartAbandoned" of the domain language "ShoppingCart". */
const event: EventContract = #{
  id: "ae6770c5-f955-46e6-b8e7-53c33eafb407",
  name: "CartAbandoned",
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
  type: string = "ShoppingCart.CartAbandoned";
  source: string = "/carts";
  data: EventData;
}

model EventData {
  cartId: string;
}
