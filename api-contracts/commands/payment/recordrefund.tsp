// m1spec-artifact: command 8b3606a6-779d-44ba-8bb6-853907d5ad14/81859837-4af9-4862-b1f7-3aabdd55d31a
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RecordRefund" of the domain language "Payment". */
const command: CommandContract = #{
  id: "81859837-4af9-4862-b1f7-3aabdd55d31a",
  name: "RecordRefund",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/refunds/record-result",
  },
};

model input {
  refundId: string;
  charge: Charge;
}

model computed {}

model output {
  refund: Refund;
}

model `context` {}

/** The provider's own record of an authorization on a payment method - what it authorizes, captures, refunds and voids. */
model Charge {
  paymentId: string;
  providerReference: string;
  amount: int64;
  currency: string;
  capturedAmount: int64;
  refundedAmount: int64;
  status: ChargeStatus;
}

model Refund {
  paymentId: string;
  amount: int64;
  currency: string;
  status: RefundStatus;
  reason?: RefundReason;
}

enum ChargeStatus {
  Authorized: "authorized",
  Declined: "declined",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Voided: "voided",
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
