// m1spec-artifact: systemColumn ab4e4d67-c85b-41c4-946d-78cc67e38883
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "PaymentService", story by story. */
const system: SystemColumns = #{
  id: "ab4e4d67-c85b-41c4-946d-78cc67e38883",
  name: "PaymentService",
  stories: #[
    #{
      story: "dfe4d1ff-a920-4f9d-9e33-c933c2610819",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          name: "CancelPayment",
        },
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "14acfab0-aa76-431f-a754-c276b43cd742",
          name: "RefundPayment",
        },
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          name: "RecordRefund",
        },
      ],
      policies: #[
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "9632c4b8-1e27-46ff-87a2-d7f38d30f5de",
          name: "Cancel or refund payment for canceled orders",
        },
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "abbc011f-a80f-43e7-9b65-e9737b8b4253",
          name: "Record refund results",
        },
      ],
      events: #[
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
          name: "PaymentCanceled",
        },
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
          name: "RefundRequested",
        },
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "2249075a-6f33-42db-b409-b08f23842faf",
          name: "RefundSucceeded",
        },
        #{
          language: "188e5774-97f1-48ee-b34e-2386843ad653",
          id: "a56fc404-1b75-4551-a56a-84cf28910d42",
          name: "RefundFailed",
        },
      ],
    },
  ],
  endpoints: #[
    #{
      language: "188e5774-97f1-48ee-b34e-2386843ad653",
      command: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
      name: "CancelPayment",
      story: "dfe4d1ff-a920-4f9d-9e33-c933c2610819",
      method: "POST",
      url: "/payments/{paymentId}/cancel",
      payload: "model input {\n  paymentId: string;\n}\n\nmodel computed {\n  status: PaymentStatus;\n}\n\nmodel output {\n  payment: Payment;\n  charge: Charge;\n}\n\nmodel `context` {}\n\nenum PaymentStatus {\n  created,\n  authorized,\n  failed,\n  captured,\n  canceled,\n}\n\n/** A customer payment that may be authorized, captured, canceled, or refunded. */\nmodel Payment {\n  @format(\"uuid\") paymentId: string;\n  orderId: string;\n  paymentMethod: PaymentMethod;\n  status: PaymentStatus;\n}\n\n/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */\nmodel Charge {\n  @format(\"uuid\") chargeId: string;\n  paymentId: string;\n}\n\n/** The type and optional display name of the method used for a Payment. */\nmodel PaymentMethod {\n  type: string;\n  displayName?: string;\n}",
      responses: #[
        #{
          event: "PaymentCanceled",
          statusCode: 200,
          body: "{\"payment\":{\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"orderId\":\"4e8f9e39-86a5-445b-8af8-40d2fbc9c9ad\",\"paymentMethod\":{\"type\":\"card\"},\"status\":\"canceled\"},\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"}}",
        },
      ],
      publishedAt: "2026-12-06T11:34:49.944Z",
    },
    #{
      language: "188e5774-97f1-48ee-b34e-2386843ad653",
      command: "14acfab0-aa76-431f-a754-c276b43cd742",
      name: "RefundPayment",
      story: "dfe4d1ff-a920-4f9d-9e33-c933c2610819",
      method: "POST",
      url: "/payments/{paymentId}/refund",
      payload: "model input {\n  paymentId: string;\n}\n\nmodel computed {\n  refundId: string;\n  status: RefundStatus;\n}\n\nmodel output {\n  refund: Refund;\n  charge: Charge;\n}\n\nmodel `context` {}\n\nenum RefundStatus {\n  requested,\n  succeeded,\n  failed,\n}\n\n/** A requested or recorded repayment of money for a Payment. */\nmodel Refund {\n  @format(\"uuid\") refundId: string;\n  paymentId: string;\n  amount: decimal;\n  currency: string;\n  status: RefundStatus;\n}\n\n/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */\nmodel Charge {\n  @format(\"uuid\") chargeId: string;\n  paymentId: string;\n}",
      responses: #[
        #{
          event: "RefundRequested",
          statusCode: 200,
          body: "{\"refund\":{\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"amount\":100.00,\"currency\":\"USD\",\"status\":\"requested\"},\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"}}",
        },
      ],
      publishedAt: "2026-12-06T11:34:49.954Z",
    },
    #{
      language: "188e5774-97f1-48ee-b34e-2386843ad653",
      command: "81859837-4af9-4862-b1f7-3aabdd55d31a",
      name: "RecordRefund",
      story: "dfe4d1ff-a920-4f9d-9e33-c933c2610819",
      method: "POST",
      url: "/refunds/{refundId}/record-result",
      payload: "model input {\n  refundId: string;\n  result: RefundResult;\n}\n\nmodel computed {\n  status: RefundStatus;\n}\n\nmodel output {\n  refund: Refund;\n}\n\nmodel `context` {}\n\nenum RefundResult {\n  succeeded,\n  failed,\n}\n\nenum RefundStatus {\n  requested,\n  succeeded,\n  failed,\n}\n\n/** A requested or recorded repayment of money for a Payment. */\nmodel Refund {\n  @format(\"uuid\") refundId: string;\n  paymentId: string;\n  amount: decimal;\n  currency: string;\n  status: RefundStatus;\n}",
      responses: #[
        #{
          event: "RefundSucceeded",
          statusCode: 200,
          body: "{\"refund\":{\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"amount\":100.00,\"currency\":\"USD\",\"status\":\"succeeded\"}}",
        },
        #{
          event: "RefundFailed",
          statusCode: 200,
          body: "{\"refund\":{\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"amount\":100.00,\"currency\":\"USD\",\"status\":\"failed\"}}",
        },
      ],
      publishedAt: "2026-12-06T11:34:49.966Z",
    },
    #{
      language: "188e5774-97f1-48ee-b34e-2386843ad653",
      command: "2dd8484e-40ac-4983-ad4c-7e4410f49c66",
      name: "ViewPaymentStatus",
      story: "dfe4d1ff-a920-4f9d-9e33-c933c2610819",
      method: "GET",
      url: "/payments/{paymentId}/status",
      payload: "model input {\n  paymentId: string;\n}\n\nmodel computed {}\n\nmodel output {\n  paymentId: string;\n  status: PaymentStatus;\n}\n\nmodel `context` {}\n\nenum PaymentStatus {\n  created,\n  authorized,\n  failed,\n  captured,\n  canceled,\n}",
      publishedAt: "2026-12-06T12:07:31.537Z",
    },
  ],
};
