// m1spec-artifact: event aadddaec-8517-4722-bfec-47f5bb0b1c14/b878a293-09ad-4892-a819-8e629edfb07c
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderCanceled" of the domain language "Order". */
const event: EventContract = #{
  id: "b878a293-09ad-4892-a819-8e629edfb07c",
  name: "OrderCanceled",
  language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
  languageName: "Order",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"order\":{\"orderId\":\"4e8f9e39-86a5-445b-8af8-40d2fbc9c9ad\",\"customerId\":\"b2ef44b2-42cf-426a-9069-0f4dc0b2145c\",\"orderLines\":[],\"deliveryAddress\":{},\"status\":\"canceled\"},\"reason\":\"customerRequested\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"paymentStatus\":\"authorized\",\"fulfillmentId\":\"567c525f-aeb8-4a58-bd99-f27c384c143a\",\"stockReservationId\":\"80f54bc8-b93f-42e6-9898-88e6fdd823c1\"}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Order.OrderCanceled";
  source: string;
  data: EventData;
}

model EventData {
  order: Order;
  reason: OrderCancellationReason;
  paymentId: string;
  paymentStatus: PaymentCancellationState;
  fulfillmentId: string;
  stockReservationId: string;
}

enum OrderCancellationReason {
  customerRequested,
  other,
}

enum PaymentCancellationState {
  pending,
  authorized,
  captured,
  partiallyRefunded: "partially_refunded",
}

/** A customer commitment to purchase goods, which the customer can cancel and view by status. */
model Order {
  @format("uuid") orderId: string;
  customerId: string;
  orderLines: OrderLine[];
  deliveryAddress: OrderAddress;
  status: OrderStatus;
}

/** A product variant and quantity included as part of an Order. */
model OrderLine {
  productVariantId: string;
  quantity: int32;
}

/** The delivery address recorded for an Order. */
model OrderAddress {}

enum OrderStatus {
  placed,
  canceled,
  closed,
}
