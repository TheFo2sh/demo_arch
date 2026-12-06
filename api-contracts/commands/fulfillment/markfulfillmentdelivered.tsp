// m1spec-artifact: command 9fbb5969-0a21-492c-aa77-1c39cfacb8dd/d4fc0a86-443e-4032-a4a2-097a864198d7
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "MarkFulfillmentDelivered" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "d4fc0a86-443e-4032-a4a2-097a864198d7",
  name: "MarkFulfillmentDelivered",
  language: "9fbb5969-0a21-492c-aa77-1c39cfacb8dd",
  languageName: "Fulfillment",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
  restDecidedBy: "user",
};

model input {
  fulfillmentReference: string;
  deliveredAt: utcDateTime;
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
