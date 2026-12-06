// m1spec-artifact: command bf73c9aa-e4ed-4e99-a903-e44f48e822a5/87bb4d5e-855b-4889-bddf-899bfb83e87e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "VoidAuthorization" of the domain language "Payment". */
const command: CommandContract = #{
  id: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
  name: "VoidAuthorization",
  language: "bf73c9aa-e4ed-4e99-a903-e44f48e822a5",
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
