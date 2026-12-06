// m1spec-artifact: command 948e685f-70b3-440d-a72a-203aec7f5e82/6823e546-a0a4-43e0-949b-9c6e03ca2419
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ShipFulfillment" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "6823e546-a0a4-43e0-949b-9c6e03ca2419",
  name: "ShipFulfillment",
  language: "948e685f-70b3-440d-a72a-203aec7f5e82",
  languageName: "Fulfillment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/fulfillments/{fulfillmentReference}/ship",
  },
  restDecidedBy: "user",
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
