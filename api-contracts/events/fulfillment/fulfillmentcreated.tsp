// m1spec-artifact: event 1182cf38-fd3c-4780-b718-8865b1e88e2d/8a982fa7-c17c-41c3-934c-160e5fe8f619
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "FulfillmentCreated" of the domain language "Fulfillment". */
const event: EventContract = #{
  id: "8a982fa7-c17c-41c3-934c-160e5fe8f619",
  name: "FulfillmentCreated",
  language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
  languageName: "Fulfillment",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Fulfillment.FulfillmentCreated";
  source: string = "/fulfillments";
  data: EventData;
}

model EventData {
  fulfillment: Fulfillment;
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
