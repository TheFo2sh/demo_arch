// m1spec-artifact: event 8bb762d2-fa06-40c4-aea2-adc926b8f81e/d318b2af-31cf-40a7-a8d3-e6a914bed26b
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "PaymentCanceled" of the domain language "Payment". */
const event: EventContract = #{
  id: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
  name: "PaymentCanceled",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"orderReference\":\"ORD-1001\",\"payment\":{\"amount\":10000,\"currency\":\"USD\",\"status\":\"canceled\",\"orderReference\":\"ORD-1001\",\"attempts\":[],\"capturedAmount\":0},\"providerReference\":\"CHG-1001\"}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.PaymentCanceled";
  source: string;
  data: EventData;
}

model EventData {
  orderReference: string;
  payment: Payment;
  providerReference: string;
  reason?: PaymentCancellationReason;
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
