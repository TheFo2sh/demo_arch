// m1spec-artifact: command c19bc950-68af-47ec-9792-5b9ebcf04946/8665cca6-bead-4fee-b98e-4bdb95101c3a
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListFulfillmentsToShip" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "8665cca6-bead-4fee-b98e-4bdb95101c3a",
  name: "ListFulfillmentsToShip",
  language: "c19bc950-68af-47ec-9792-5b9ebcf04946",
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
