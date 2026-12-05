// m1spec-artifact: event 1182cf38-fd3c-4780-b718-8865b1e88e2d/c9f2915d-f340-4e0c-9e63-731bdae7c6fb
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "FulfillmentCanceled" of the domain language "Fulfillment". */
const event: EventContract = #{
  id: "c9f2915d-f340-4e0c-9e63-731bdae7c6fb",
  name: "FulfillmentCanceled",
  language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
  languageName: "Fulfillment",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{\"fulfillment\":{\"orderReference\":\"ORD-1001\",\"lines\":[],\"status\":\"canceled\"},\"reason\":\"order_canceled\"}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Fulfillment.FulfillmentCanceled";
  source: string;
  data: EventData;
}

model EventData {
  fulfillment: Fulfillment;
  reason: FulfillmentCancellationReason;
}

/** The preparation and delivery of items from a customer order. */
model Fulfillment {
  orderReference: string;
  lines: FulfillmentLine[];
  status: FulfillmentStatus;
  carrier?: string;
  trackingNumber?: string;
  shippedAt?: utcDateTime;
  deliveredAt?: utcDateTime;
}

enum FulfillmentCancellationReason {
  OrderCanceled: "order_canceled",
  UnableToFulfill: "unable_to_fulfill",
  Other: "other",
}

/** A quantity from an order line included in a Fulfillment. */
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
