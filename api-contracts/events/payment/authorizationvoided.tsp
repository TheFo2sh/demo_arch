// m1spec-artifact: event 8b3606a6-779d-44ba-8bb6-853907d5ad14/0fd9ffe9-83bc-41c7-b386-ff919ce9781f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "AuthorizationVoided" of the domain language "Payment". */
const event: EventContract = #{
  id: "0fd9ffe9-83bc-41c7-b386-ff919ce9781f",
  name: "AuthorizationVoided",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"charge\":{\"paymentId\":\"PAY-1001\",\"providerReference\":\"CHG-1001\",\"amount\":10000,\"currency\":\"USD\",\"capturedAmount\":0,\"refundedAmount\":0,\"status\":\"voided\"}}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.AuthorizationVoided";
  source: string;
  data: EventData;
}

model EventData {
  charge: Charge;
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
