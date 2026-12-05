// m1spec-artifact: event 0d861f6c-eb97-4b6c-98df-64512d98c646/86779b50-4b7a-4841-a2c7-d3397d2098c0
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderClosed" of the domain language "Order". */
const event: EventContract = #{
  id: "86779b50-4b7a-4841-a2c7-d3397d2098c0",
  name: "OrderClosed",
  language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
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
