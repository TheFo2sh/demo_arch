// m1spec-artifact: systemContract 1343d57f-c51f-4e91-8dd9-fc687cc85f4d
// The API contract of the system "PaymentProvider", as M1Spec publishes it: each operation is a command's contract.
// Add, change or remove operations here and M1Spec brings them into the commands when you bring the changes in.

import "@typespec/http";
using TypeSpec.Http;

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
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
@tag("domainStoryId:4f8fa57e-cdfd-4769-b80e-86c83174432e")
@tag("domainLanguageId:3f38fba9-df90-4e90-a85c-f90a2f9008ec")
@tag("type:command")
@tag("source:VoidAuthorization")
@route("/charges/{chargeId}/void")
@post
op VoidAuthorization(@path chargeId: string, @body body: VoidAuthorizationInput): VoidAuthorization200Response;

model RefundChargeInput {
  refundId: string;
  amount: decimal;
}

model RefundChargeOutput {
  charge: Charge;
  refundId: string;
  amount: decimal;
  reason?: string;
}

/** ChargeRefunded, RefundDeclined */
model RefundCharge200Response {
  @statusCode statusCode: 200;
  @body body: RefundChargeOutput;
}

@tag("PaymentProvider")
@tag("domainStoryId:4f8fa57e-cdfd-4769-b80e-86c83174432e")
@tag("domainLanguageId:3f38fba9-df90-4e90-a85c-f90a2f9008ec")
@tag("type:command")
@tag("source:RefundCharge")
@route("/charges/{chargeId}/refund")
@post
op RefundCharge(@path chargeId: string, @body body: RefundChargeInput): RefundCharge200Response;
