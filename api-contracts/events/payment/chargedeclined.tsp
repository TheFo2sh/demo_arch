// m1spec-artifact: event 188e5774-97f1-48ee-b34e-2386843ad653/499b4002-fc13-4c94-a36b-efebf04b5f4d
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ChargeDeclined" of the domain language "Payment". */
const event: EventContract = #{
  id: "499b4002-fc13-4c94-a36b-efebf04b5f4d",
  name: "ChargeDeclined",
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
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
  type: string = "Payment.ChargeDeclined";
  source: string = "/charges";
  data: EventData;
}

model EventData {
  charge: Charge;
  declineReason?: string;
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
