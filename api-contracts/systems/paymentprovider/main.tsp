// m1spec-artifact: systemContract 1343d57f-c51f-4e91-8dd9-fc687cc85f4d
// The API contract of the system "PaymentProvider", as M1Spec publishes it. Written by M1Spec: not read back.

import "@typespec/http";
using TypeSpec.Http;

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

model VoidAuthorizationInput {}

model VoidAuthorizationOutput {
  charge: Charge;
}

/** AuthorizationVoided */
model VoidAuthorization200Response {
  @statusCode statusCode: 200;
  @body body: VoidAuthorizationOutput;
}

@tag("PaymentProvider")
@tag("domainStoryId:10881f44-38e3-4caf-a09f-ccbb6581ae08")
@tag("domainLanguageId:8b3606a6-779d-44ba-8bb6-853907d5ad14")
@tag("type:command")
@tag("source:VoidAuthorization")
@route("/charges/{providerReference}/void")
@post
op VoidAuthorization(@path providerReference: string, @body body: VoidAuthorizationInput): VoidAuthorization200Response;

model RefundChargeInput {
  paymentId: string;
  amount: int64;
}

model RefundChargeOutput {
  charge: Charge;
  paymentId: string;
  amount: int64;
  declineReason?: string;
}

/** ChargeRefunded, RefundDeclined */
model RefundCharge200Response {
  @statusCode statusCode: 200;
  @body body: RefundChargeOutput;
}

@tag("PaymentProvider")
@tag("domainStoryId:10881f44-38e3-4caf-a09f-ccbb6581ae08")
@tag("domainLanguageId:8b3606a6-779d-44ba-8bb6-853907d5ad14")
@tag("type:command")
@tag("source:RefundCharge")
@route("/charges/{providerReference}/refund")
@post
op RefundCharge(@path providerReference: string, @body body: RefundChargeInput): RefundCharge200Response;
