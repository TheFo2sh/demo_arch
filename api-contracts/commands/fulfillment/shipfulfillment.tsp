// m1spec-artifact: command 1182cf38-fd3c-4780-b718-8865b1e88e2d/6823e546-a0a4-43e0-949b-9c6e03ca2419
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ShipFulfillment" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "6823e546-a0a4-43e0-949b-9c6e03ca2419",
  name: "ShipFulfillment",
  language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
  languageName: "Fulfillment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/fulfillments/{fulfillmentReference}/ship",
  },
};

model input {
  fulfillmentReference: string;
  carrier: string;
  trackingNumber?: string;
}

model computed {}

model output {
  fulfillment: Fulfillment;
}

model `context` {}

model Fulfillment {
  orderReference: string;
  lines: FulfillmentLine[];
  status: FulfillmentStatus;
  carrier?: string;
  trackingNumber?: string;
  shippedAt?: utcDateTime;
  deliveredAt?: utcDateTime;
}

model FulfillmentLine {
  orderLineReference: string;
  quantity: int32;
}

enum FulfillmentStatus {
  Preparing: "preparing",
  Shipped: "shipped",
  Delivered: "delivered",
  Canceled: "canceled",
}
