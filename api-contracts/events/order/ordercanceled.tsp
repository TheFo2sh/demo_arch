// m1spec-artifact: event d140fb9e-92b7-47f2-b40c-e5675360ed19/b878a293-09ad-4892-a819-8e629edfb07c
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderCanceled" of the domain language "Order". */
const event: EventContract = #{
  id: "b878a293-09ad-4892-a819-8e629edfb07c",
  name: "OrderCanceled",
  language: "d140fb9e-92b7-47f2-b40c-e5675360ed19",
  languageName: "Order",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Order.OrderCanceled";
  source: string = "/orders";
  data: EventData;
}

model EventData {
  order: Order;
  reason: OrderCancellationReason;
}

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

model OrderLine {
  productReference: string;
  variantReference: string;
  productTitle: string;
  sku?: string;
  quantity: int32;
  unitPrice: int64;
}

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
