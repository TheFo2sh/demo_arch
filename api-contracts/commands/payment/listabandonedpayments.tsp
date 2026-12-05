// m1spec-artifact: command de1bf796-63df-48fe-b3ee-1888f29aa8aa/b190502f-6d8c-4039-bcb9-51a63c3e1f78
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListAbandonedPayments" of the domain language "Payment". */
const command: CommandContract = #{
  id: "b190502f-6d8c-4039-bcb9-51a63c3e1f78",
  name: "ListAbandonedPayments",
  language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/payments/abandoned",
  },
  restDecidedBy: "user",
};

model input {
  olderThanHours?: int32;
}

model computed {}

model output {
  payments: Payment[];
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
