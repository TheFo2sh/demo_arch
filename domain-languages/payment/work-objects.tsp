// m1spec-artifact: workObjects 188e5774-97f1-48ee-b34e-2386843ad653
import "../../m1spec/main.tsp";

using M1Spec;

/** The work objects of the domain language "Payment", as TypeSpec models. */
const workObjects: WorkObjectSchema = #{
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
  languageName: "Payment",
};

/** A customer payment that may be authorized, captured, canceled, or refunded. */
@workObject("ae237997-1113-4fd8-89c7-0f1114136289")
@icon("/iconify/mdi/credit-card-clock-outline.svg")
model Payment {
  @format("uuid") paymentId: string;
  orderId: string;
  paymentMethod: PaymentMethod;
  status: PaymentStatus;
}

/** The type and optional display name of the method used for a Payment. */
@workObject("b15cf9e9-7f21-4e79-bb67-cf2ffcfd1993")
@icon("/iconify/mdi/credit-card-outline.svg")
model PaymentMethod {
  type: string;
  displayName?: string;
}

/** A recorded attempt to process a Payment. */
@workObject("09fe9f5c-2b0a-4341-8001-8c7e0a9679da")
@icon("/iconify/mdi/swap-horizontal-circle-outline.svg")
model PaymentAttempt {
  @format("uuid") paymentAttemptId: string;
  paymentId: string;
}

/** A requested or recorded repayment of money for a Payment. */
@workObject("faff01fc-36df-4686-b3a2-0178197c1649")
@icon("/iconify/mdi/cash-refund.svg")
model Refund {
  @format("uuid") refundId: string;
  paymentId: string;
  amount: decimal;
  currency: string;
  status: RefundStatus;
}

/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */
@workObject("94a987cf-1edc-4570-bd49-0f924f4a3672")
@icon("/iconify/mdi/bank-outline.svg")
model Charge {
  @format("uuid") chargeId: string;
  paymentId: string;
}

enum PaymentStatus {
  created,
  authorized,
  failed,
  captured,
  canceled,
}

enum RefundStatus {
  requested,
  succeeded,
  failed,
}
