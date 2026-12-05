// m1spec-artifact: command 1182cf38-fd3c-4780-b718-8865b1e88e2d/653488cb-417e-4efc-b2f4-4cb6f3fbb769
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelFulfillment" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
  name: "CancelFulfillment",
  language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
  languageName: "Fulfillment",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
};

model input {
  fulfillmentReference: string;
  reason: FulfillmentCancellationReason;
}

model computed {}

model output {
  fulfillment: Fulfillment;
}

model `context` {}

enum FulfillmentCancellationReason {
  OrderCanceled: "order_canceled",
  UnableToFulfill: "unable_to_fulfill",
  Other: "other",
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
