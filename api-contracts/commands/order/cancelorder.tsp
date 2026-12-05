// m1spec-artifact: command 0d861f6c-eb97-4b6c-98df-64512d98c646/3f82318c-9140-4fea-ac41-21290be41c1f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelOrder" of the domain language "Order". */
const command: CommandContract = #{
  id: "3f82318c-9140-4fea-ac41-21290be41c1f",
  name: "CancelOrder",
  language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
  languageName: "Order",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/orders/{orderNumber}/cancel",
  },
  restDecidedBy: "user",
};

model input {
  orderNumber: string;
  reason: OrderCancellationReason;
}

model computed {
  status: OrderStatus;
  paymentStatus: PaymentStatus;
}

model output {
  order: Order;
  reason: OrderCancellationReason;
  paymentStatus: PaymentStatus;
  reservations: ReservationReference[];
}

model `context` {}

model ReservationReference {
  reference: string;
}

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
