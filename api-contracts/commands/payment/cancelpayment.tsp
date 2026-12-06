// m1spec-artifact: command 188e5774-97f1-48ee-b34e-2386843ad653/80a18fd4-96c5-478f-a61c-fd64ea24fb32
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelPayment" of the domain language "Payment". */
const command: CommandContract = #{
  id: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
  name: "CancelPayment",
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
  languageName: "Payment",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/payments/{paymentId}/cancel",
  },
  restDecidedBy: "user",
};

model input {
  paymentId: string;
}

model computed {
  status: PaymentStatus;
}

model output {
  payment: Payment;
  charge: Charge;
}

model `context` {}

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
