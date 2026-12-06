// m1spec-artifact: command 9fbb5969-0a21-492c-aa77-1c39cfacb8dd/653488cb-417e-4efc-b2f4-4cb6f3fbb769
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelFulfillment" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
  name: "CancelFulfillment",
  language: "9fbb5969-0a21-492c-aa77-1c39cfacb8dd",
  languageName: "Fulfillment",
  rest: #{
    enabled: false,
    method: "POST",
    url: "/fulfillments/{fulfillmentId}/cancel",
  },
  restDecidedBy: "user",
};

model input {
  fulfillmentId: string;
}

model computed {
  status: FulfillmentStatus;
}

model output {
  fulfillment: Fulfillment;
}

model `context` {}

enum FulfillmentStatus {
  created,
  shipped,
  delivered,
  canceled,
}

/** The preparation and delivery of items from a customer order. */
model Fulfillment {
  @format("uuid") fulfillmentId: string;
  orderId: string;
  fulfillmentLines: FulfillmentLine[];
  status: FulfillmentStatus;
}

/** A quantity from an order line included in a Fulfillment. */
model FulfillmentLine {
  orderLineId: string;
  quantity: int32;
}
