// m1spec-artifact: command d140fb9e-92b7-47f2-b40c-e5675360ed19/3f82318c-9140-4fea-ac41-21290be41c1f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelOrder" of the domain language "Order". */
const command: CommandContract = #{
  id: "3f82318c-9140-4fea-ac41-21290be41c1f",
  name: "CancelOrder",
  language: "d140fb9e-92b7-47f2-b40c-e5675360ed19",
  languageName: "Order",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/orders/cancel",
  },
};

model input {
  orderReference: string;
  reason: OrderCancellationReason;
}

model computed {}

model output {
  order: Order;
}

model `context` {}

enum OrderCancellationReason {
  RequestedByCustomer: "requested_by_customer",
  PaymentFailed: "payment_failed",
  OutOfStock: "out_of_stock",
  Other: "other",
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
