// m1spec-artifact: command bf73c9aa-e4ed-4e99-a903-e44f48e822a5/9a8468d1-9b9b-48dd-a4fe-c6d396666a36
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RefundCharge" of the domain language "Payment". */
const command: CommandContract = #{
  id: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
  name: "RefundCharge",
  language: "bf73c9aa-e4ed-4e99-a903-e44f48e822a5",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/charges/{chargeId}/refund",
  },
  restDecidedBy: "user",
};

model input {
  chargeId: string;
  refundId: string;
  amount: decimal;
}

model computed {}

model output {
  charge: Charge;
  refundId: string;
  amount: decimal;
  reason?: string;
}

model `context` {}

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}
