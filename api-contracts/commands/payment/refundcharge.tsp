// m1spec-artifact: command 8bb762d2-fa06-40c4-aea2-adc926b8f81e/9a8468d1-9b9b-48dd-a4fe-c6d396666a36
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RefundCharge" of the domain language "Payment". */
const command: CommandContract = #{
  id: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
  name: "RefundCharge",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/charges/{chargeId}/refund",
  },
  restDecidedBy: "ai",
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
