// m1spec-artifact: event 8b3606a6-779d-44ba-8bb6-853907d5ad14/f5f255f5-16a1-4953-8b8f-52403fff4830
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundDeclined" of the domain language "Payment". */
const event: EventContract = #{
  id: "f5f255f5-16a1-4953-8b8f-52403fff4830",
  name: "RefundDeclined",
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
  type: string = "Payment.RefundDeclined";
  source: string = "/charges";
  data: EventData;
}

model EventData {
  charge: Charge;
  refundId: string;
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
