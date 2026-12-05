// m1spec-artifact: command 8b3606a6-779d-44ba-8bb6-853907d5ad14/9a8468d1-9b9b-48dd-a4fe-c6d396666a36
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RefundCharge" of the domain language "Payment". */
const command: CommandContract = #{
  id: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
  name: "RefundCharge",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/charges/refund",
  },
};

model input {
  chargeId: string;
  refundId: string;
  amount: int64;
}

model computed {}

model output {
  charge: Charge;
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

enum ChargeStatus {
  Authorized: "authorized",
  Declined: "declined",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Voided: "voided",
}
