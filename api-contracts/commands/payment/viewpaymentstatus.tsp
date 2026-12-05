// m1spec-artifact: command 8bb762d2-fa06-40c4-aea2-adc926b8f81e/2dd8484e-40ac-4983-ad4c-7e4410f49c66
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewPaymentStatus" of the domain language "Payment". */
const command: CommandContract = #{
  id: "2dd8484e-40ac-4983-ad4c-7e4410f49c66",
  name: "ViewPaymentStatus",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/payments/{paymentId}",
  },
  restDecidedBy: "user",
};

model input {
  paymentId: string;
}

model computed {}

model output {
  payment: Payment;
}

model `context` {}

model Payment {
  amount: int64;
  currency: string;
  status: PaymentStatus;
  orderReference?: string;
  paymentMethod?: PaymentMethod;
  attempts: PaymentAttempt[];
  capturedAmount: int64;
  cancellationReason?: PaymentCancellationReason;
}

enum PaymentStatus {
  Pending: "pending",
  Authorized: "authorized",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Failed: "failed",
  Canceled: "canceled",
}

model PaymentMethod {
  type: PaymentMethodType;
  displayName?: string;
}

model PaymentAttempt {
  paymentId: string;
  amount: int64;
  currency: string;
  paymentMethod?: PaymentMethodType;
  status: PaymentAttemptStatus;
  attemptedAt: utcDateTime;
}

enum PaymentCancellationReason {
  RequestedByPayer: "requested_by_payer",
  Duplicate: "duplicate",
  Fraud: "fraud",
}

enum PaymentMethodType {
  Card: "card",
  BankAccount: "bank_account",
  Wallet: "wallet",
  Cash: "cash",
  BuyNowPayLater: "buy_now_pay_later",
  Other: "other",
}

enum PaymentAttemptStatus {
  Succeeded: "succeeded",
  Pending: "pending",
  Failed: "failed",
}
