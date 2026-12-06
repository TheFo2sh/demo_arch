// m1spec-artifact: command 9fbb5969-0a21-492c-aa77-1c39cfacb8dd/8665cca6-bead-4fee-b98e-4bdb95101c3a
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListFulfillmentsToShip" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "8665cca6-bead-4fee-b98e-4bdb95101c3a",
  name: "ListFulfillmentsToShip",
  language: "9fbb5969-0a21-492c-aa77-1c39cfacb8dd",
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
