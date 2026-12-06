// m1spec-artifact: event 188e5774-97f1-48ee-b34e-2386843ad653/c2a7ba82-9886-45cb-b944-32f2d2b5417d
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ChargeRefunded" of the domain language "Payment". */
const event: EventContract = #{
  id: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
  name: "ChargeRefunded",
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"},\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"amount\":100.00}",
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
  refundId: string;
  amount: decimal;
}

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}
