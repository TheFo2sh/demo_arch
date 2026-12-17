// m1spec-artifact: command 792adce0-3a6d-4fcf-a56d-3b173c8efaff/81859837-4af9-4862-b1f7-3aabdd55d31a
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "RecordRefund" of the domain language "Payment". */
const command: CommandContract = #{
  id: "81859837-4af9-4862-b1f7-3aabdd55d31a",
  name: "RecordRefund",
  language: "792adce0-3a6d-4fcf-a56d-3b173c8efaff",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/refunds/{refundId}/record-result",
  },
  restDecidedBy: "user",
};

model input {
  refundId: string;
  result: RefundResult;
}

model computed {
  status: RefundStatus;
}

model output {
  refund: Refund;
}

model `context` {}

enum RefundResult {
  succeeded,
  failed,
}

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
