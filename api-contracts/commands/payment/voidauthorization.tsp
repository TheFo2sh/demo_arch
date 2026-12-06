// m1spec-artifact: command 188e5774-97f1-48ee-b34e-2386843ad653/87bb4d5e-855b-4889-bddf-899bfb83e87e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "VoidAuthorization" of the domain language "Payment". */
const command: CommandContract = #{
  id: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
  name: "VoidAuthorization",
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/charges/{chargeId}/void",
  },
  restDecidedBy: "user",
};

model input {
  chargeId: string;
}

model computed {}

model output {
  charge: Charge;
}

model `context` {}

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}
