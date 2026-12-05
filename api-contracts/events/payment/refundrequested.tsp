// m1spec-artifact: event de1bf796-63df-48fe-b3ee-1888f29aa8aa/aed10c8f-f3e2-47b3-bf06-8b19b683fb83
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundRequested" of the domain language "Payment". */
const event: EventContract = #{
  id: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
  name: "RefundRequested",
  language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"refund\":{\"paymentId\":\"PAY-1001\",\"amount\":10000,\"currency\":\"USD\",\"status\":\"pending\"},\"providerReference\":\"CHG-1001\"}",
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
  providerReference: string;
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
