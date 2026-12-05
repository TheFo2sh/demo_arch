// m1spec-artifact: event 8bb762d2-fa06-40c4-aea2-adc926b8f81e/c2a7ba82-9886-45cb-b944-32f2d2b5417d
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ChargeRefunded" of the domain language "Payment". */
const event: EventContract = #{
  id: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
  name: "ChargeRefunded",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"charge\":{\"paymentId\":\"PAY-1001\",\"providerReference\":\"CHG-1001\",\"amount\":10000,\"currency\":\"USD\",\"capturedAmount\":10000,\"refundedAmount\":10000,\"status\":\"refunded\"},\"paymentId\":\"PAY-1001\",\"amount\":10000}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.ChargeRefunded";
  source: string;
  data: EventData;
}

model EventData {
  charge: Charge;
  paymentId: string;
  amount: int64;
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
