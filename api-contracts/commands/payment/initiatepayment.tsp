// m1spec-artifact: command de1bf796-63df-48fe-b3ee-1888f29aa8aa/c71e54e6-9bc2-4650-809d-a2ec8774166f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "InitiatePayment" of the domain language "Payment". */
const command: CommandContract = #{
  id: "c71e54e6-9bc2-4650-809d-a2ec8774166f",
  name: "InitiatePayment",
  language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/payments",
  },
  restDecidedBy: "user",
};

model input {
  amount: int64;
  currency: string;
  orderReference?: string;
  paymentMethod?: PaymentMethod;
}

model computed {}

model output {
  payment: Payment;
}

model `context` {}

model PaymentMethod {
  type: PaymentMethodType;
  displayName?: string;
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

enum PaymentMethodType {
  Card: "card",
  BankAccount: "bank_account",
  Wallet: "wallet",
  Cash: "cash",
  BuyNowPayLater: "buy_now_pay_later",
  Other: "other",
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

enum PaymentAttemptStatus {
  Succeeded: "succeeded",
  Pending: "pending",
  Failed: "failed",
}
