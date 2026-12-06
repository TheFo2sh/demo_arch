// m1spec-artifact: systemContract b938331f-d389-4bcc-9eb0-db49d6c32942
// The API contract of the system "OrderManagementService", as M1Spec publishes it: each operation is a command's contract.
// Add, change or remove operations here and M1Spec brings them into the commands when you bring the changes in.

import "@typespec/http";
using TypeSpec.Http;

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

model CancelOrderInput {
  reason: OrderCancellationReason;
}

model CancelOrderOutput {
  order: Order;
  reason: OrderCancellationReason;
  paymentId: string;
  paymentStatus: PaymentCancellationState;
  fulfillmentId: string;
  stockReservationId: string;
}

/** OrderCanceled */
model CancelOrder200Response {
  @statusCode statusCode: 200;
  @body body: CancelOrderOutput;
}

@tag("OrderManagementService")
@tag("domainStoryId:4f8fa57e-cdfd-4769-b80e-86c83174432e")
@tag("domainLanguageId:aadddaec-8517-4722-bfec-47f5bb0b1c14")
@tag("type:command")
@tag("source:CancelOrder")
@route("/orders/{orderId}/cancel")
@post
op CancelOrder(@path orderId: string, @body body: CancelOrderInput): CancelOrder200Response;

model ViewCustomerOrdersInput {
  orderId: string;
}

model ViewCustomerOrdersOutput {
  order: Order;
}

@tag("OrderManagementService")
@tag("domainStoryId:4f8fa57e-cdfd-4769-b80e-86c83174432e")
@tag("domainLanguageId:aadddaec-8517-4722-bfec-47f5bb0b1c14")
@tag("type:command")
@tag("source:ViewCustomerOrders")
@route("/orders")
@get
op ViewCustomerOrders(@query orderId: string): ViewCustomerOrdersOutput;
