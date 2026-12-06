// m1spec-artifact: command aadddaec-8517-4722-bfec-47f5bb0b1c14/6720db30-8bc4-4766-9708-ef26f3fdb697
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewCustomerOrders" of the domain language "Order". */
const command: CommandContract = #{
  id: "6720db30-8bc4-4766-9708-ef26f3fdb697",
  name: "ViewCustomerOrders",
  language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
  languageName: "Order",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/orders",
  },
  restDecidedBy: "user",
};

model input {
  orderId: string;
}

model computed {}

model output {
  order: Order;
}

model `context` {}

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
