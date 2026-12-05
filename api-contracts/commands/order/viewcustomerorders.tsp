// m1spec-artifact: command b6645ef9-d874-4044-b1e7-e5fd820fad72/6720db30-8bc4-4766-9708-ef26f3fdb697
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewCustomerOrders" of the domain language "Order". */
const command: CommandContract = #{
  id: "6720db30-8bc4-4766-9708-ef26f3fdb697",
  name: "ViewCustomerOrders",
  language: "b6645ef9-d874-4044-b1e7-e5fd820fad72",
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
