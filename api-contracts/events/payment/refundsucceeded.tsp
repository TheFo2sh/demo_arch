// m1spec-artifact: event 8b3606a6-779d-44ba-8bb6-853907d5ad14/2249075a-6f33-42db-b409-b08f23842faf
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundSucceeded" of the domain language "Payment". */
const event: EventContract = #{
  id: "2249075a-6f33-42db-b409-b08f23842faf",
  name: "RefundSucceeded",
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
  type: string = "Payment.RefundSucceeded";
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
