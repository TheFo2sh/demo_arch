// m1spec-artifact: event d140fb9e-92b7-47f2-b40c-e5675360ed19/86779b50-4b7a-4841-a2c7-d3397d2098c0
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderClosed" of the domain language "Order". */
const event: EventContract = #{
  id: "86779b50-4b7a-4841-a2c7-d3397d2098c0",
  name: "OrderClosed",
  language: "d140fb9e-92b7-47f2-b40c-e5675360ed19",
  languageName: "Order",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{\"orderNumber\":\"ORD-1001\",\"status\":\"closed\"}",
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
  orderNumber: string;
  status: OrderStatus;
}

enum OrderStatus {
  Open: "open",
  Canceled: "canceled",
  Closed: "closed",
}
