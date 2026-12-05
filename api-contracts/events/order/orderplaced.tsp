// m1spec-artifact: event 0d861f6c-eb97-4b6c-98df-64512d98c646/4cbc1bbf-b0fb-41bc-9723-a9af1da64618
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderPlaced" of the domain language "Order". */
const event: EventContract = #{
  id: "4cbc1bbf-b0fb-41bc-9723-a9af1da64618",
  name: "OrderPlaced",
  language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
  languageName: "Order",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{\"order\":{\"orderNumber\":\"ORD-1001\",\"lines\":[],\"shippingAddress\":{\"recipient\":\"Ava Smith\",\"addressLine1\":\"1 Main Street\",\"city\":\"London\",\"country\":\"GB\"},\"totalAmount\":10000,\"currency\":\"USD\",\"status\":\"open\",\"placedAt\":\"2025-01-15T10:00:00Z\"}}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Order.OrderPlaced";
  source: string;
  data: EventData;
}

model EventData {
  order: Order;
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

enum OrderStatus {
  Open: "open",
  Canceled: "canceled",
  Closed: "closed",
}
