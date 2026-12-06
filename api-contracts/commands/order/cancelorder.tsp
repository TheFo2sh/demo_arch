// m1spec-artifact: command aadddaec-8517-4722-bfec-47f5bb0b1c14/3f82318c-9140-4fea-ac41-21290be41c1f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelOrder" of the domain language "Order". */
const command: CommandContract = #{
  id: "3f82318c-9140-4fea-ac41-21290be41c1f",
  name: "CancelOrder",
  language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
  languageName: "Order",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/orders/{orderId}/cancel",
  },
  restDecidedBy: "user",
};

model input {
  orderId: string;
  reason: OrderCancellationReason;
}

model computed {
  status: OrderStatus;
}

model output {
  order: Order;
  reason: OrderCancellationReason;
  paymentId: string;
  paymentStatus: PaymentCancellationState;
  fulfillmentId: string;
  stockReservationId: string;
}

model `context` {}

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

enum OrderStatus {
  placed,
  canceled,
  closed,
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
