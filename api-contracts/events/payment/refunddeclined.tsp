// m1spec-artifact: event 8bb762d2-fa06-40c4-aea2-adc926b8f81e/f5f255f5-16a1-4953-8b8f-52403fff4830
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundDeclined" of the domain language "Payment". */
const event: EventContract = #{
  id: "f5f255f5-16a1-4953-8b8f-52403fff4830",
  name: "RefundDeclined",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"charge\":{\"paymentId\":\"PAY-1001\",\"providerReference\":\"CHG-1001\",\"amount\":10000,\"currency\":\"USD\",\"capturedAmount\":10000,\"refundedAmount\":0,\"status\":\"captured\"},\"paymentId\":\"PAY-1001\",\"amount\":10000,\"declineReason\":\"Refund window expired\"}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.RefundDeclined";
  source: string;
  data: EventData;
}

model EventData {
  charge: Charge;
  paymentId: string;
  amount: int64;
  declineReason?: string;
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

enum ChargeStatus {
  Authorized: "authorized",
  Declined: "declined",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Voided: "voided",
}
