// m1spec-artifact: command 8bb762d2-fa06-40c4-aea2-adc926b8f81e/9a8468d1-9b9b-48dd-a4fe-c6d396666a36
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RefundCharge" of the domain language "Payment". */
const command: CommandContract = #{
  id: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
  name: "RefundCharge",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/charges/{providerReference}/refund",
  },
  restDecidedBy: "user",
};

model input {
  providerReference: string;
  paymentId: string;
  amount: int64;
}

model computed {
  status: ChargeStatus;
}

model output {
  charge: Charge;
  paymentId: string;
  amount: int64;
  declineReason?: string;
}

model `context` {}

enum ChargeStatus {
  Authorized: "authorized",
  Declined: "declined",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Voided: "voided",
}

/** The provider's own record of an authorization on a payment method, including what it authorizes, captures, refunds, and voids. */
model Charge {
  paymentId: string;
  providerReference: string;
  amount: int64;
  currency: string;
  capturedAmount: int64;
  refundedAmount: int64;
  status: ChargeStatus;
}
