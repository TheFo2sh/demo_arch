// m1spec-artifact: systemColumn 1343d57f-c51f-4e91-8dd9-fc687cc85f4d
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "PaymentProvider", story by story. */
const system: SystemColumns = #{
  id: "1343d57f-c51f-4e91-8dd9-fc687cc85f4d",
  name: "PaymentProvider",
  stories: #[
    #{
      story: "a6a09cc4-9b27-4bad-80d2-13ab5a2e55cd",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
          id: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
          name: "VoidAuthorization",
        },
        #{
          language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
          id: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
          name: "RefundCharge",
        },
      ],
      policies: #[
        #{
          language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
          id: "e4071a82-13d9-4cc5-ae1c-a7bc5545aa0f",
          name: "Void canceled authorizations",
        },
        #{
          language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
          id: "cff374ed-595f-4249-82c6-71b4375df614",
          name: "Pay back requested refunds",
        },
      ],
      events: #[
        #{
          language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
          id: "0fd9ffe9-83bc-41c7-b386-ff919ce9781f",
          name: "AuthorizationVoided",
        },
        #{
          language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
          id: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
          name: "ChargeRefunded",
        },
        #{
          language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
          id: "f5f255f5-16a1-4953-8b8f-52403fff4830",
          name: "RefundDeclined",
        },
      ],
    },
  ],
  endpoints: #[
    #{
      language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
      command: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
      name: "VoidAuthorization",
      story: "a6a09cc4-9b27-4bad-80d2-13ab5a2e55cd",
      method: "POST",
      url: "/charges/{chargeId}/void",
      payload: "model input {\n  chargeId: string;\n}\n\nmodel computed {}\n\nmodel output {\n  charge: Charge;\n}\n\nmodel `context` {}\n\n/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */\nmodel Charge {\n  @format(\"uuid\") chargeId: string;\n  paymentId: string;\n}",
      responses: #[
        #{
          event: "AuthorizationVoided",
          statusCode: 200,
          body: "{\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"}}",
        },
      ],
      publishedAt: "2026-12-06T11:34:49.949Z",
    },
    #{
      language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
      command: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
      name: "RefundCharge",
      story: "a6a09cc4-9b27-4bad-80d2-13ab5a2e55cd",
      method: "POST",
      url: "/charges/{chargeId}/refund",
      payload: "model input {\n  chargeId: string;\n  refundId: string;\n  amount: decimal;\n}\n\nmodel computed {}\n\nmodel output {\n  charge: Charge;\n  refundId: string;\n  amount: decimal;\n  reason?: string;\n}\n\nmodel `context` {}\n\n/** The provider's record of an authorization on a payment method, including authorization, capture, refund, and void activity. */\nmodel Charge {\n  @format(\"uuid\") chargeId: string;\n  paymentId: string;\n}",
      responses: #[
        #{
          event: "ChargeRefunded",
          statusCode: 200,
          body: "{\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"},\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"amount\":100.00}",
        },
        #{
          event: "RefundDeclined",
          statusCode: 200,
          body: "{\"charge\":{\"chargeId\":\"906b684b-0e28-4654-a706-9444b0b534ee\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\"},\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"amount\":100.00,\"reason\":\"Refund window expired\"}",
        },
      ],
      publishedAt: "2026-12-06T11:34:49.960Z",
    },
  ],
};
