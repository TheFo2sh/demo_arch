// m1spec-artifact: command 720135b0-8a9e-4faf-b821-3c8d78db6777/8665cca6-bead-4fee-b98e-4bdb95101c3a
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListFulfillmentsToShip" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "8665cca6-bead-4fee-b98e-4bdb95101c3a",
  name: "ListFulfillmentsToShip",
  language: "720135b0-8a9e-4faf-b821-3c8d78db6777",
  languageName: "Fulfillment",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/fulfillments/to-ship",
  },
  restDecidedBy: "user",
};

model input {
  locationReference?: string;
}

model computed {}

model output {
  fulfillments: Fulfillment[];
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
