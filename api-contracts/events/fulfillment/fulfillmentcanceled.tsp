// m1spec-artifact: event 948e685f-70b3-440d-a72a-203aec7f5e82/c9f2915d-f340-4e0c-9e63-731bdae7c6fb
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "FulfillmentCanceled" of the domain language "Fulfillment". */
const event: EventContract = #{
  id: "c9f2915d-f340-4e0c-9e63-731bdae7c6fb",
  name: "FulfillmentCanceled",
  language: "948e685f-70b3-440d-a72a-203aec7f5e82",
  languageName: "Fulfillment",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{\"fulfillment\":{\"fulfillmentId\":\"567c525f-aeb8-4a58-bd99-f27c384c143a\",\"orderId\":\"4e8f9e39-86a5-445b-8af8-40d2fbc9c9ad\",\"fulfillmentLines\":[],\"status\":\"canceled\"}}",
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

enum FulfillmentStatus {
  created,
  shipped,
  delivered,
  canceled,
}
