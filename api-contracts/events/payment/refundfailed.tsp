// m1spec-artifact: event 8b3606a6-779d-44ba-8bb6-853907d5ad14/a56fc404-1b75-4551-a56a-84cf28910d42
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundFailed" of the domain language "Payment". */
const event: EventContract = #{
  id: "a56fc404-1b75-4551-a56a-84cf28910d42",
  name: "RefundFailed",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.RefundFailed";
  source: string = "/refunds";
  data: EventData;
}

model EventData {
  refund: Refund;
}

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
