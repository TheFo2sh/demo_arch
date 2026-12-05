// m1spec-artifact: command 8b3606a6-779d-44ba-8bb6-853907d5ad14/80a18fd4-96c5-478f-a61c-fd64ea24fb32
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelPayment" of the domain language "Payment". */
const command: CommandContract = #{
  id: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
  name: "CancelPayment",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/payments/cancel",
  },
};

model input {
  paymentId: string;
  reason?: PaymentCancellationReason;
}

model computed {}

model output {
  payment: Payment;
}

model `context` {}

enum PaymentCancellationReason {
  RequestedByPayer: "requested_by_payer",
  Duplicate: "duplicate",
  Fraud: "fraud",
}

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
