// m1spec-artifact: event bf73c9aa-e4ed-4e99-a903-e44f48e822a5/44cdb9a1-e229-45ee-a979-a2040cfb7a0f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ChargeCaptured" of the domain language "Payment". */
const event: EventContract = #{
  id: "44cdb9a1-e229-45ee-a979-a2040cfb7a0f",
  name: "ChargeCaptured",
  language: "bf73c9aa-e4ed-4e99-a903-e44f48e822a5",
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
  type: string = "Payment.ChargeCaptured";
  source: string = "/charges";
  data: EventData;
}

model EventData {
  charge: Charge;
  amount: int64;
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
