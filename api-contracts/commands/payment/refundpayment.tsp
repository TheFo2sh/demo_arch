// m1spec-artifact: command bf73c9aa-e4ed-4e99-a903-e44f48e822a5/14acfab0-aa76-431f-a754-c276b43cd742
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RefundPayment" of the domain language "Payment". */
const command: CommandContract = #{
  id: "14acfab0-aa76-431f-a754-c276b43cd742",
  name: "RefundPayment",
  language: "bf73c9aa-e4ed-4e99-a903-e44f48e822a5",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/payments/{paymentId}/refund",
  },
  restDecidedBy: "user",
};

model input {
  paymentId: string;
}

model computed {
  refundId: string;
  status: RefundStatus;
}

model output {
  refund: Refund;
  charge: Charge;
}

model `context` {}

enum RefundStatus {
  requested,
  succeeded,
  failed,
}

/** A requested or recorded repayment of money for a Payment. */
model Refund {
  @format("uuid") refundId: string;
  paymentId: string;
  amount: decimal;
  currency: string;
  status: RefundStatus;
}

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}
