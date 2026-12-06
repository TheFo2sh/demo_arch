// m1spec-artifact: event 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c/7a6d129b-3510-454d-ace6-92a5e54f80cd
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "CartItemQuantityChanged" of the domain language "ShoppingCart". */
const event: EventContract = #{
  id: "7a6d129b-3510-454d-ace6-92a5e54f80cd",
  name: "CartItemQuantityChanged",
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
  type: string = "ShoppingCart.CartItemQuantityChanged";
  source: string = "/carts";
  data: EventData;
}

model EventData {
  cartId: string;
  variantReference: string;
  quantity: int32;
}
