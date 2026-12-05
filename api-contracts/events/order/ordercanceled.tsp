// m1spec-artifact: event 0d861f6c-eb97-4b6c-98df-64512d98c646/b878a293-09ad-4892-a819-8e629edfb07c
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderCanceled" of the domain language "Order". */
const event: EventContract = #{
  id: "b878a293-09ad-4892-a819-8e629edfb07c",
  name: "OrderCanceled",
  language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
  languageName: "Order",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"order\":{\"orderNumber\":\"ORD-1001\",\"lines\":[],\"shippingAddress\":{\"recipient\":\"Ava Smith\",\"addressLine1\":\"1 Main Street\",\"city\":\"London\",\"country\":\"GB\"},\"totalAmount\":10000,\"currency\":\"USD\",\"status\":\"canceled\",\"placedAt\":\"2025-01-15T10:00:00Z\"},\"reason\":\"requested_by_customer\",\"paymentStatus\":\"authorized\",\"reservations\":[{\"reference\":\"RES-1001\"}]}",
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
  paymentStatus: PaymentStatus;
  reservations: ReservationReference[];
}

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

enum OrderCancellationReason {
  RequestedByCustomer: "requested_by_customer",
  PaymentFailed: "payment_failed",
  OutOfStock: "out_of_stock",
  Other: "other",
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

enum OrderStatus {
  Open: "open",
  Canceled: "canceled",
  Closed: "closed",
}
