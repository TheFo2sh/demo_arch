// m1spec-artifact: command 8bb762d2-fa06-40c4-aea2-adc926b8f81e/80a18fd4-96c5-478f-a61c-fd64ea24fb32
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelPayment" of the domain language "Payment". */
const command: CommandContract = #{
  id: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
  name: "CancelPayment",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/payments/{orderReference}/cancel",
  },
  restDecidedBy: "user",
};

model input {
  orderReference: string;
  reason?: PaymentCancellationReason;
}

model computed {
  status: PaymentStatus;
  providerReference: string;
}

model output {
  orderReference: string;
  payment: Payment;
  providerReference: string;
}

model `context` {}

enum PaymentCancellationReason {
  RequestedByPayer: "requested_by_payer",
  Duplicate: "duplicate",
  Fraud: "fraud",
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

/** A customer payment that may be authorized, captured, canceled, or refunded. */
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

/** The type and optional display name of the method used for a Payment. */
model PaymentMethod {
  type: PaymentMethodType;
  displayName?: string;
}

/** A recorded attempt to process a Payment. */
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
