// m1spec-artifact: systemContract ab4e4d67-c85b-41c4-946d-78cc67e38883
// The API contract of the system "PaymentService", as M1Spec publishes it. Written by M1Spec: not read back.

import "@typespec/http";
using TypeSpec.Http;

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

enum RefundReason {
  Duplicate: "duplicate",
  Fraud: "fraud",
  RequestedByPayer: "requested_by_payer",
}

enum RefundStatus {
  Pending: "pending",
  Succeeded: "succeeded",
  Failed: "failed",
}

/** A requested or recorded repayment of money for a Payment. */
model Refund {
  paymentId: string;
  amount: int64;
  currency: string;
  status: RefundStatus;
  reason?: RefundReason;
}

enum ChargeStatus {
  Authorized: "authorized",
  Declined: "declined",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Voided: "voided",
}

/** The provider's own record of an authorization on a payment method, including what it authorizes, captures, refunds, and voids. */
model Charge {
  paymentId: string;
  providerReference: string;
  amount: int64;
  currency: string;
  capturedAmount: int64;
  refundedAmount: int64;
  status: ChargeStatus;
}

model CancelPaymentInput {
  reason?: PaymentCancellationReason;
}

model CancelPaymentOutput {
  orderReference: string;
  payment: Payment;
  providerReference: string;
}

/** PaymentCanceled */
model CancelPayment200Response {
  @statusCode statusCode: 200;
  @body body: CancelPaymentOutput;
}

@tag("PaymentService")
@tag("domainStoryId:10881f44-38e3-4caf-a09f-ccbb6581ae08")
@tag("domainLanguageId:8b3606a6-779d-44ba-8bb6-853907d5ad14")
@tag("type:command")
@tag("source:CancelPayment")
@route("/payments/{orderReference}/cancel")
@post
op CancelPayment(@path orderReference: string, @body body: CancelPaymentInput): CancelPayment200Response;

model RefundPaymentInput {
  amount?: int64;
  reason?: RefundReason;
}

model RefundPaymentOutput {
  refund: Refund;
  providerReference: string;
}

/** RefundRequested */
model RefundPayment200Response {
  @statusCode statusCode: 200;
  @body body: RefundPaymentOutput;
}

@tag("PaymentService")
@tag("domainStoryId:10881f44-38e3-4caf-a09f-ccbb6581ae08")
@tag("domainLanguageId:8b3606a6-779d-44ba-8bb6-853907d5ad14")
@tag("type:command")
@tag("source:RefundPayment")
@route("/payments/{orderReference}/refund")
@post
op RefundPayment(@path orderReference: string, @body body: RefundPaymentInput): RefundPayment200Response;

model RecordRefundInput {
  charge: Charge;
}

model RecordRefundOutput {
  refund: Refund;
}

/** RefundSucceeded, RefundFailed */
model RecordRefund200Response {
  @statusCode statusCode: 200;
  @body body: RecordRefundOutput;
}

@tag("PaymentService")
@tag("domainStoryId:10881f44-38e3-4caf-a09f-ccbb6581ae08")
@tag("domainLanguageId:8b3606a6-779d-44ba-8bb6-853907d5ad14")
@tag("type:command")
@tag("source:RecordRefund")
@route("/refunds/{paymentId}/record-result")
@post
op RecordRefund(@path paymentId: string, @body body: RecordRefundInput): RecordRefund200Response;
