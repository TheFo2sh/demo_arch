// m1spec-artifact: command de1bf796-63df-48fe-b3ee-1888f29aa8aa/ae26bb25-83f7-422c-b75c-d294cd7e5b5a
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CaptureCharge" of the domain language "Payment". */
const command: CommandContract = #{
  id: "ae26bb25-83f7-422c-b75c-d294cd7e5b5a",
  name: "CaptureCharge",
  language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/charges/capture",
  },
  restDecidedBy: "user",
};

model input {
  chargeId: string;
  amount?: int64;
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
