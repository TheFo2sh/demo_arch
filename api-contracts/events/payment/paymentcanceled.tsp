// m1spec-artifact: event 8bb762d2-fa06-40c4-aea2-adc926b8f81e/d318b2af-31cf-40a7-a8d3-e6a914bed26b
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "PaymentCanceled" of the domain language "Payment". */
const event: EventContract = #{
  id: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
  name: "PaymentCanceled",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"payment\":{\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"orderId\":\"4e8f9e39-86a5-445b-8af8-40d2fbc9c9ad\",\"paymentMethod\":{\"type\":\"card\"},\"status\":\"canceled\"},\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"}}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.PaymentCanceled";
  source: string;
  data: EventData;
}

model EventData {
  payment: Payment;
  charge: Charge;
}

/** A customer payment that may be authorized, captured, canceled, or refunded. */
model Payment {
  @format("uuid") paymentId: string;
  orderId: string;
  paymentMethod: PaymentMethod;
  status: PaymentStatus;
}

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}

/** The type and optional display name of the method used for a Payment. */
model PaymentMethod {
  type: string;
  displayName?: string;
}

enum PaymentStatus {
  created,
  authorized,
  failed,
  captured,
  canceled,
}
