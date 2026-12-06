// m1spec-artifact: event aadddaec-8517-4722-bfec-47f5bb0b1c14/86779b50-4b7a-4841-a2c7-d3397d2098c0
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderClosed" of the domain language "Order". */
const event: EventContract = #{
  id: "86779b50-4b7a-4841-a2c7-d3397d2098c0",
  name: "OrderClosed",
  language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
  languageName: "Order",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{\"orderId\":\"4e8f9e39-86a5-445b-8af8-40d2fbc9c9ad\",\"status\":\"closed\"}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Order.OrderClosed";
  source: string;
  data: EventData;
}

model EventData {
  orderId: string;
  status: OrderStatus;
}

enum OrderStatus {
  placed,
  canceled,
  closed,
}
