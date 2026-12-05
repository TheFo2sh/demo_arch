// m1spec-artifact: command de1bf796-63df-48fe-b3ee-1888f29aa8aa/14acfab0-aa76-431f-a754-c276b43cd742
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RefundPayment" of the domain language "Payment". */
const command: CommandContract = #{
  id: "14acfab0-aa76-431f-a754-c276b43cd742",
  name: "RefundPayment",
  language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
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
