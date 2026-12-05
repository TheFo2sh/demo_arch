// m1spec-artifact: event c19bc950-68af-47ec-9792-5b9ebcf04946/ca251c73-588b-464e-97a0-9171b70d0d28
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "FulfillmentShipped" of the domain language "Fulfillment". */
const event: EventContract = #{
  id: "ca251c73-588b-464e-97a0-9171b70d0d28",
  name: "FulfillmentShipped",
  language: "c19bc950-68af-47ec-9792-5b9ebcf04946",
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
  type: string = "Fulfillment.FulfillmentShipped";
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
