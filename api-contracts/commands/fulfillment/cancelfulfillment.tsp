// m1spec-artifact: command 2516ebaa-2109-4646-b1cc-a0e2941e2509/653488cb-417e-4efc-b2f4-4cb6f3fbb769
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelFulfillment" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
  name: "CancelFulfillment",
  language: "2516ebaa-2109-4646-b1cc-a0e2941e2509",
  languageName: "Fulfillment",
  rest: #{
    enabled: false,
    method: "POST",
    url: "/fulfillments/{orderReference}/cancel",
  },
  restDecidedBy: "user",
};

model input {
  orderReference: string;
  reason: FulfillmentCancellationReason;
}

model computed {
  status: FulfillmentStatus;
}

model output {
  fulfillment: Fulfillment;
}

model `context` {}

enum FulfillmentCancellationReason {
  OrderCanceled: "order_canceled",
  UnableToFulfill: "unable_to_fulfill",
  Other: "other",
}

enum FulfillmentStatus {
  Preparing: "preparing",
  Shipped: "shipped",
  Delivered: "delivered",
  Canceled: "canceled",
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

/** A quantity from an order line included in a Fulfillment. */
model FulfillmentLine {
  orderLineReference: string;
  quantity: int32;
}
