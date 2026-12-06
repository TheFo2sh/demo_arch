// m1spec-artifact: event 188e5774-97f1-48ee-b34e-2386843ad653/8554aee7-4e7c-4e08-83a5-b96d678ff79e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "PaymentCreated" of the domain language "Payment". */
const event: EventContract = #{
  id: "8554aee7-4e7c-4e08-83a5-b96d678ff79e",
  name: "PaymentCreated",
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
  languageName: "Payment",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.PaymentCreated";
  source: string = "/payments";
  data: EventData;
}

model EventData {
  payment: Payment;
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
