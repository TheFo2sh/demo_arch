// m1spec-artifact: command 8b3606a6-779d-44ba-8bb6-853907d5ad14/87bb4d5e-855b-4889-bddf-899bfb83e87e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "VoidAuthorization" of the domain language "Payment". */
const command: CommandContract = #{
  id: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
  name: "VoidAuthorization",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/charges/{providerReference}/void",
  },
  restDecidedBy: "ai",
};

model input {
  providerReference: string;
}

model computed {
  status: ChargeStatus;
}

model output {
  charge: Charge;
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
