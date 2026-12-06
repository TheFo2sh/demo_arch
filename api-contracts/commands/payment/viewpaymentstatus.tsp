// m1spec-artifact: command bf73c9aa-e4ed-4e99-a903-e44f48e822a5/2dd8484e-40ac-4983-ad4c-7e4410f49c66
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewPaymentStatus" of the domain language "Payment". */
const command: CommandContract = #{
  id: "2dd8484e-40ac-4983-ad4c-7e4410f49c66",
  name: "ViewPaymentStatus",
  language: "bf73c9aa-e4ed-4e99-a903-e44f48e822a5",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/payments/{paymentId}/status",
  },
  restDecidedBy: "user",
};

model input {
  paymentId: string;
}

model computed {}

model output {
  paymentId: string;
  status: PaymentStatus;
}

model `context` {}

enum PaymentStatus {
  Pending: "pending",
  Authorized: "authorized",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Failed: "failed",
  Canceled: "canceled",
}
