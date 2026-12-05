// m1spec-artifact: command 1182cf38-fd3c-4780-b718-8865b1e88e2d/692a904b-b456-40ad-8461-70ce747a5ff6
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CreateFulfillment" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "692a904b-b456-40ad-8461-70ce747a5ff6",
  name: "CreateFulfillment",
  language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
  languageName: "Fulfillment",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
};

model input {
  orderReference: string;
  lines: FulfillmentLine[];
}

model computed {}

model output {
  fulfillment: Fulfillment;
}

model `context` {}

model FulfillmentLine {
  orderLineReference: string;
  quantity: int32;
}

model Fulfillment {
  orderReference: string;
  lines: FulfillmentLine[];
  status: FulfillmentStatus;
  carrier?: string;
  trackingNumber?: string;
  shippedAt?: utcDateTime;
  deliveredAt?: utcDateTime;
}

enum FulfillmentStatus {
  Preparing: "preparing",
  Shipped: "shipped",
  Delivered: "delivered",
  Canceled: "canceled",
}
