// m1spec-artifact: event 3f38fba9-df90-4e90-a85c-f90a2f9008ec/aed10c8f-f3e2-47b3-bf06-8b19b683fb83
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundRequested" of the domain language "Payment". */
const event: EventContract = #{
  id: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
  name: "RefundRequested",
  language: "3f38fba9-df90-4e90-a85c-f90a2f9008ec",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"refund\":{\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"amount\":100.00,\"currency\":\"USD\",\"status\":\"requested\"},\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"}}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.RefundRequested";
  source: string;
  data: EventData;
}

model EventData {
  refund: Refund;
  charge: Charge;
}

/** A requested or recorded repayment of money for a Payment. */
model Refund {
  @format("uuid") refundId: string;
  paymentId: string;
  amount: decimal;
  currency: string;
  status: RefundStatus;
}

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}

enum RefundStatus {
  requested,
  succeeded,
  failed,
}
