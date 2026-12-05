// m1spec-artifact: command 0d861f6c-eb97-4b6c-98df-64512d98c646/6720db30-8bc4-4766-9708-ef26f3fdb697
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewCustomerOrders" of the domain language "Order". */
const command: CommandContract = #{
  id: "6720db30-8bc4-4766-9708-ef26f3fdb697",
  name: "ViewCustomerOrders",
  language: "0d861f6c-eb97-4b6c-98df-64512d98c646",
  languageName: "Order",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/orders",
  },
  restDecidedBy: "user",
};

model input {
  orderNumber: string;
}

model computed {}

model output {
  order: OrderStatusView;
}

model `context` {}

model OrderStatusView {
  orderNumber: string;
  status: OrderStatus;
}

enum OrderStatus {
  Open: "open",
  Canceled: "canceled",
  Closed: "closed",
}
