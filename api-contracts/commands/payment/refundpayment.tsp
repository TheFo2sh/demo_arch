// m1spec-artifact: command 188e5774-97f1-48ee-b34e-2386843ad653/14acfab0-aa76-431f-a754-c276b43cd742
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RefundPayment" of the domain language "Payment". */
const command: CommandContract = #{
  id: "14acfab0-aa76-431f-a754-c276b43cd742",
  name: "RefundPayment",
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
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
