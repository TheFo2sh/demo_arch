// m1spec-artifact: event 8bb762d2-fa06-40c4-aea2-adc926b8f81e/fad8c998-8ec9-4c29-b7e5-e5304ae24468
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ChargeAuthorized" of the domain language "Payment". */
const event: EventContract = #{
  id: "fad8c998-8ec9-4c29-b7e5-e5304ae24468",
  name: "ChargeAuthorized",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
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
  type: string = "Payment.ChargeAuthorized";
  source: string = "/charges";
  data: EventData;
}

model EventData {
  charge: Charge;
}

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
