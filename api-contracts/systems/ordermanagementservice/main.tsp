// m1spec-artifact: systemContract b938331f-d389-4bcc-9eb0-db49d6c32942
// The API contract of the system "OrderManagementService", as M1Spec publishes it. Written by M1Spec: not read back.

import "@typespec/http";
using TypeSpec.Http;

enum PaymentStatus {
  Pending: "pending",
  Authorized: "authorized",
  Captured: "captured",
  PartiallyRefunded: "partially_refunded",
  Refunded: "refunded",
  Failed: "failed",
  Canceled: "canceled",
}

enum OrderCancellationReason {
  RequestedByCustomer: "requested_by_customer",
  PaymentFailed: "payment_failed",
  OutOfStock: "out_of_stock",
  Other: "other",
}

enum OrderStatus {
  Open: "open",
  Canceled: "canceled",
  Closed: "closed",
}

model ReservationReference {
  reference: string;
}

/** A customer commitment to purchase goods, which a customer can cancel and view by status. */
model Order {
  orderNumber: string;
  customerReference?: string;
  lines: OrderLine[];
  shippingAddress: OrderAddress;
  totalAmount: int64;
  currency: string;
  status: OrderStatus;
  placedAt: utcDateTime;
}

/** A product variant and quantity included as part of an Order. */
model OrderLine {
  productReference: string;
  variantReference: string;
  productTitle: string;
  sku?: string;
  quantity: int32;
  unitPrice: int64;
}

/** The delivery address recorded for an Order. */
model OrderAddress {
  recipient: string;
  addressLine1: string;
  addressLine2?: string;
  city: string;
  region?: string;
  postalCode?: string;
  country: string;
}

model OrderStatusView {
  orderNumber: string;
  status: OrderStatus;
}

model CancelOrderInput {
  reason: OrderCancellationReason;
}

model CancelOrderOutput {
  order: Order;
  reason: OrderCancellationReason;
  paymentStatus: PaymentStatus;
  reservations: ReservationReference[];
}

/** OrderCanceled */
model CancelOrder200Response {
  @statusCode statusCode: 200;
  @body body: CancelOrderOutput;
}

@tag("OrderManagementService")
@tag("domainStoryId:10881f44-38e3-4caf-a09f-ccbb6581ae08")
@tag("domainLanguageId:d140fb9e-92b7-47f2-b40c-e5675360ed19")
@tag("type:command")
@tag("source:CancelOrder")
@route("/orders/{orderNumber}/cancel")
@post
op CancelOrder(@path orderNumber: string, @body body: CancelOrderInput): CancelOrder200Response;

model ViewCustomerOrdersInput {
  orderNumber: string;
}

model ViewCustomerOrdersOutput {
  order: OrderStatusView;
}

@tag("OrderManagementService")
@tag("domainStoryId:10881f44-38e3-4caf-a09f-ccbb6581ae08")
@tag("domainLanguageId:d140fb9e-92b7-47f2-b40c-e5675360ed19")
@tag("type:command")
@tag("source:ViewCustomerOrders")
@route("/orders")
@get
op ViewCustomerOrders(@query orderNumber: string): ViewCustomerOrdersOutput;
