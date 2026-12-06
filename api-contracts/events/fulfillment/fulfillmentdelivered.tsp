// m1spec-artifact: event 720135b0-8a9e-4faf-b821-3c8d78db6777/86f64413-8e88-4d8e-b5c6-808a0d1a8207
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "FulfillmentDelivered" of the domain language "Fulfillment". */
const event: EventContract = #{
  id: "86f64413-8e88-4d8e-b5c6-808a0d1a8207",
  name: "FulfillmentDelivered",
  language: "720135b0-8a9e-4faf-b821-3c8d78db6777",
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
  type: string = "Fulfillment.FulfillmentDelivered";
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
