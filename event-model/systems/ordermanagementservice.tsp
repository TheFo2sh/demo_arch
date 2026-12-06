// m1spec-artifact: systemColumn b938331f-d389-4bcc-9eb0-db49d6c32942
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "OrderManagementService", story by story. */
const system: SystemColumns = #{
  id: "b938331f-d389-4bcc-9eb0-db49d6c32942",
  name: "OrderManagementService",
  stories: #[
    #{
      story: "4f8fa57e-cdfd-4769-b80e-86c83174432e",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
          id: "3f82318c-9140-4fea-ac41-21290be41c1f",
          name: "CancelOrder",
        },
        #{
          language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
          id: "6720db30-8bc4-4766-9708-ef26f3fdb697",
          name: "ViewCustomerOrders",
        },
      ],
      policies: #[],
      events: #[
        #{
          language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
          id: "b878a293-09ad-4892-a819-8e629edfb07c",
          name: "OrderCanceled",
        },
        #{
          language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
          id: "4cbc1bbf-b0fb-41bc-9723-a9af1da64618",
          name: "OrderPlaced",
        },
        #{
          language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
          id: "86779b50-4b7a-4841-a2c7-d3397d2098c0",
          name: "OrderClosed",
        },
      ],
    },
  ],
  endpoints: #[
    #{
      language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
      command: "3f82318c-9140-4fea-ac41-21290be41c1f",
      name: "CancelOrder",
      story: "4f8fa57e-cdfd-4769-b80e-86c83174432e",
      method: "POST",
      url: "/orders/{orderId}/cancel",
      payload: "model input {\n  orderId: string;\n  reason: OrderCancellationReason;\n}\n\nmodel computed {\n  status: OrderStatus;\n}\n\nmodel output {\n  order: Order;\n  reason: OrderCancellationReason;\n  paymentId: string;\n  paymentStatus: PaymentCancellationState;\n  fulfillmentId: string;\n  stockReservationId: string;\n}\n\nmodel `context` {}\n\nenum OrderCancellationReason {\n  customerRequested,\n  other,\n}\n\nenum PaymentCancellationState {\n  pending,\n  authorized,\n  captured,\n  partiallyRefunded: \"partially_refunded\",\n}\n\nenum OrderStatus {\n  placed,\n  canceled,\n  closed,\n}\n\n/** A customer commitment to purchase goods, which the customer can cancel and view by status. */\nmodel Order {\n  @format(\"uuid\") orderId: string;\n  customerId: string;\n  orderLines: OrderLine[];\n  deliveryAddress: OrderAddress;\n  status: OrderStatus;\n}\n\n/** A product variant and quantity included as part of an Order. */\nmodel OrderLine {\n  productVariantId: string;\n  quantity: int32;\n}\n\n/** The delivery address recorded for an Order. */\nmodel OrderAddress {}",
      responses: #[
        #{
          event: "OrderCanceled",
          statusCode: 200,
          body: "{\"order\":{\"orderId\":\"4e8f9e39-86a5-445b-8af8-40d2fbc9c9ad\",\"customerId\":\"b2ef44b2-42cf-426a-9069-0f4dc0b2145c\",\"orderLines\":[],\"deliveryAddress\":{},\"status\":\"canceled\"},\"reason\":\"customerRequested\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"paymentStatus\":\"authorized\",\"fulfillmentId\":\"567c525f-aeb8-4a58-bd99-f27c384c143a\",\"stockReservationId\":\"80f54bc8-b93f-42e6-9898-88e6fdd823c1\"}",
        },
      ],
      publishedAt: "2026-12-06T11:34:49.937Z",
    },
    #{
      language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
      command: "6720db30-8bc4-4766-9708-ef26f3fdb697",
      name: "ViewCustomerOrders",
      story: "4f8fa57e-cdfd-4769-b80e-86c83174432e",
      method: "GET",
      url: "/orders",
      payload: "model input {\n  orderId: string;\n}\n\nmodel computed {}\n\nmodel output {\n  order: Order;\n}\n\nmodel `context` {}\n\n/** A customer commitment to purchase goods, which the customer can cancel and view by status. */\nmodel Order {\n  @format(\"uuid\") orderId: string;\n  customerId: string;\n  orderLines: OrderLine[];\n  deliveryAddress: OrderAddress;\n  status: OrderStatus;\n}\n\n/** A product variant and quantity included as part of an Order. */\nmodel OrderLine {\n  productVariantId: string;\n  quantity: int32;\n}\n\n/** The delivery address recorded for an Order. */\nmodel OrderAddress {}\n\nenum OrderStatus {\n  placed,\n  canceled,\n  closed,\n}",
      responses: #[],
      publishedAt: "2026-12-06T11:34:49.973Z",
    },
  ],
};
