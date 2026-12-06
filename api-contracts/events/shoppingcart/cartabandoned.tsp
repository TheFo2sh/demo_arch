// m1spec-artifact: event 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/ae6770c5-f955-46e6-b8e7-53c33eafb407
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "CartAbandoned" of the domain language "ShoppingCart". */
const event: EventContract = #{
  id: "ae6770c5-f955-46e6-b8e7-53c33eafb407",
  name: "CartAbandoned",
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
  type: string = "ShoppingCart.CartAbandoned";
  source: string = "/carts";
  data: EventData;
}

model EventData {
  cartId: string;
}
