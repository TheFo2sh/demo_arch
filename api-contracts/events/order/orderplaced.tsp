// m1spec-artifact: event d140fb9e-92b7-47f2-b40c-e5675360ed19/4cbc1bbf-b0fb-41bc-9723-a9af1da64618
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderPlaced" of the domain language "Order". */
const event: EventContract = #{
  id: "4cbc1bbf-b0fb-41bc-9723-a9af1da64618",
  name: "OrderPlaced",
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
  type: string = "Order.OrderPlaced";
  source: string = "/orders";
  data: EventData;
}

model EventData {
  order: Order;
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
