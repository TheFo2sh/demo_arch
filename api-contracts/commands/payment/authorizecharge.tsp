// m1spec-artifact: command de1bf796-63df-48fe-b3ee-1888f29aa8aa/c8145aa6-09fd-44dd-9178-f6b22858b6bc
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "AuthorizeCharge" of the domain language "Payment". */
const command: CommandContract = #{
  id: "c8145aa6-09fd-44dd-9178-f6b22858b6bc",
  name: "AuthorizeCharge",
  language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/charges/authorize",
  },
  restDecidedBy: "user",
};

model input {
  paymentId: string;
  amount: int64;
  currency: string;
  paymentMethod?: PaymentMethod;
}

model computed {}

model output {
  charge: Charge;
}

model `context` {}

model PaymentMethod {
  type: PaymentMethodType;
  displayName?: string;
}

/** The provider's own record of an authorization on a payment method - what it authorizes, captures, refunds and voids. */
model Charge {
  paymentId: string;
  providerReference: string;
  amount: int64;
  currency: string;
  capturedAmount: int64;
  refundedAmount: int64;
  status: ChargeStatus;
}

enum PaymentMethodType {
  Card: "card",
  BankAccount: "bank_account",
  Wallet: "wallet",
  Cash: "cash",
  BuyNowPayLater: "buy_now_pay_later",
  Other: "other",
}

enum ChargeStatus {
  Authorized: "authorized",
  Declined: "declined",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Voided: "voided",
}
