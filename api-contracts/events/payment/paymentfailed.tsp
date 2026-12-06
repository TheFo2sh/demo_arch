// m1spec-artifact: event 188e5774-97f1-48ee-b34e-2386843ad653/6469b0fc-70bb-4899-9329-febcf08311a1
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "PaymentFailed" of the domain language "Payment". */
const event: EventContract = #{
  id: "6469b0fc-70bb-4899-9329-febcf08311a1",
  name: "PaymentFailed",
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
  type: string = "Payment.PaymentFailed";
  source: string = "/payments";
  data: EventData;
}

model EventData {
  payment: Payment;
  attempt: PaymentAttempt;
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

model PaymentAttempt {
  paymentId: string;
  amount: int64;
  currency: string;
  paymentMethod?: PaymentMethodType;
  status: PaymentAttemptStatus;
  attemptedAt: utcDateTime;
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
