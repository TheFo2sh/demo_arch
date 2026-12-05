// m1spec-artifact: event de1bf796-63df-48fe-b3ee-1888f29aa8aa/2249075a-6f33-42db-b409-b08f23842faf
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundSucceeded" of the domain language "Payment". */
const event: EventContract = #{
  id: "2249075a-6f33-42db-b409-b08f23842faf",
  name: "RefundSucceeded",
  language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"refund\":{\"paymentId\":\"PAY-1001\",\"amount\":10000,\"currency\":\"USD\",\"status\":\"succeeded\"}}",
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
  paymentId: string;
  amount: int64;
  currency: string;
  status: RefundStatus;
  reason?: RefundReason;
}

enum RefundStatus {
  Pending: "pending",
  Succeeded: "succeeded",
  Failed: "failed",
}

enum RefundReason {
  Duplicate: "duplicate",
  Fraud: "fraud",
  RequestedByPayer: "requested_by_payer",
}
