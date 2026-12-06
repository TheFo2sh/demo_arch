// m1spec-artifact: systemContract ab4e4d67-c85b-41c4-946d-78cc67e38883
// The API contract of the system "PaymentService", as M1Spec publishes it: each operation is a command's contract.
// Add, change or remove operations here and M1Spec brings them into the commands when you bring the changes in.

import "@typespec/http";
using TypeSpec.Http;

enum PaymentStatus {
  created,
  authorized,
  failed,
  captured,
  canceled,
}

/** A customer payment that may be authorized, captured, canceled, or refunded. */
model Payment {
  @format("uuid") paymentId: string;
  orderId: string;
  paymentMethod: PaymentMethod;
  status: PaymentStatus;
}

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}

/** The type and optional display name of the method used for a Payment. */
model PaymentMethod {
  type: string;
  displayName?: string;
}

enum RefundStatus {
  requested,
  succeeded,
  failed,
}

/** A requested or recorded repayment of money for a Payment. */
model Refund {
  @format("uuid") refundId: string;
  paymentId: string;
  amount: decimal;
  currency: string;
  status: RefundStatus;
}

enum RefundResult {
  succeeded,
  failed,
}

model CancelPaymentInput {}

model CancelPaymentOutput {
  payment: Payment;
  charge: Charge;
}

/** PaymentCanceled */
model CancelPayment200Response {
  @statusCode statusCode: 200;
  @body body: CancelPaymentOutput;
}

@tag("PaymentService")
@tag("domainStoryId:4f8fa57e-cdfd-4769-b80e-86c83174432e")
@tag("domainLanguageId:3f38fba9-df90-4e90-a85c-f90a2f9008ec")
@tag("type:command")
@tag("source:CancelPayment")
@route("/payments/{paymentId}/cancel")
@post
op CancelPayment(@path paymentId: string, @body body: CancelPaymentInput): CancelPayment200Response;

model RefundPaymentInput {}

model RefundPaymentOutput {
  refund: Refund;
  charge: Charge;
}

/** RefundRequested */
model RefundPayment200Response {
  @statusCode statusCode: 200;
  @body body: RefundPaymentOutput;
}

@tag("PaymentService")
@tag("domainStoryId:4f8fa57e-cdfd-4769-b80e-86c83174432e")
@tag("domainLanguageId:3f38fba9-df90-4e90-a85c-f90a2f9008ec")
@tag("type:command")
@tag("source:RefundPayment")
@route("/payments/{paymentId}/refund")
@post
op RefundPayment(@path paymentId: string, @body body: RefundPaymentInput): RefundPayment200Response;

model RecordRefundInput {
  result: RefundResult;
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
@tag("domainStoryId:4f8fa57e-cdfd-4769-b80e-86c83174432e")
@tag("domainLanguageId:3f38fba9-df90-4e90-a85c-f90a2f9008ec")
@tag("type:command")
@tag("source:RecordRefund")
@route("/refunds/{refundId}/record-result")
@post
op RecordRefund(@path refundId: string, @body body: RecordRefundInput): RecordRefund200Response;

model ViewPaymentStatusInput {}

model ViewPaymentStatusOutput {
  paymentId: string;
  status: PaymentStatus;
}

@tag("PaymentService")
@tag("domainStoryId:4f8fa57e-cdfd-4769-b80e-86c83174432e")
@tag("domainLanguageId:3f38fba9-df90-4e90-a85c-f90a2f9008ec")
@tag("type:command")
@tag("source:ViewPaymentStatus")
@route("/payments/{paymentId}/status")
@get
op ViewPaymentStatus(@path paymentId: string): ViewPaymentStatusOutput;
