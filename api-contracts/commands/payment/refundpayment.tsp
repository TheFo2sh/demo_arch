// m1spec-artifact: command 8bb762d2-fa06-40c4-aea2-adc926b8f81e/14acfab0-aa76-431f-a754-c276b43cd742
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RefundPayment" of the domain language "Payment". */
const command: CommandContract = #{
  id: "14acfab0-aa76-431f-a754-c276b43cd742",
  name: "RefundPayment",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/payments/{orderReference}/refund",
  },
  restDecidedBy: "user",
};

model input {
  orderReference: string;
  amount?: int64;
  reason?: RefundReason;
}

model computed {
  status: RefundStatus;
  providerReference: string;
}

model output {
  refund: Refund;
  providerReference: string;
}

model `context` {}

enum RefundReason {
  Duplicate: "duplicate",
  Fraud: "fraud",
  RequestedByPayer: "requested_by_payer",
}

enum RefundStatus {
  Pending: "pending",
  Succeeded: "succeeded",
  Failed: "failed",
}

/** A requested or recorded repayment of money for a Payment. */
model Refund {
  paymentId: string;
  amount: int64;
  currency: string;
  status: RefundStatus;
  reason?: RefundReason;
}
