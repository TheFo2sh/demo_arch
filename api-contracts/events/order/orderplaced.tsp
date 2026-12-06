// m1spec-artifact: event aadddaec-8517-4722-bfec-47f5bb0b1c14/4cbc1bbf-b0fb-41bc-9723-a9af1da64618
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderPlaced" of the domain language "Order". */
const event: EventContract = #{
  id: "4cbc1bbf-b0fb-41bc-9723-a9af1da64618",
  name: "OrderPlaced",
  language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
  languageName: "Order",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{\"order\":{\"orderId\":\"4e8f9e39-86a5-445b-8af8-40d2fbc9c9ad\",\"customerId\":\"b2ef44b2-42cf-426a-9069-0f4dc0b2145c\",\"orderLines\":[],\"deliveryAddress\":{},\"status\":\"placed\"}}",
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
