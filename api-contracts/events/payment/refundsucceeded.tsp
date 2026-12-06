// m1spec-artifact: event 188e5774-97f1-48ee-b34e-2386843ad653/2249075a-6f33-42db-b409-b08f23842faf
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundSucceeded" of the domain language "Payment". */
const event: EventContract = #{
  id: "2249075a-6f33-42db-b409-b08f23842faf",
  name: "RefundSucceeded",
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"refund\":{\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"amount\":100.00,\"currency\":\"USD\",\"status\":\"succeeded\"}}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.RefundSucceeded";
  source: string;
  data: EventData;
}

model EventData {
  refund: Refund;
}

/** A requested or recorded repayment of money for a Payment. */
model Refund {
  @format("uuid") refundId: string;
  paymentId: string;
  amount: decimal;
  currency: string;
  status: RefundStatus;
}

enum RefundStatus {
  requested,
  succeeded,
  failed,
}
