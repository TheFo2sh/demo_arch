// m1spec-artifact: event 3f38fba9-df90-4e90-a85c-f90a2f9008ec/0fd9ffe9-83bc-41c7-b386-ff919ce9781f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "AuthorizationVoided" of the domain language "Payment". */
const event: EventContract = #{
  id: "0fd9ffe9-83bc-41c7-b386-ff919ce9781f",
  name: "AuthorizationVoided",
  language: "3f38fba9-df90-4e90-a85c-f90a2f9008ec",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"}}",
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

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}
