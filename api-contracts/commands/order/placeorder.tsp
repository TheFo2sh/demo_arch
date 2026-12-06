// m1spec-artifact: command aadddaec-8517-4722-bfec-47f5bb0b1c14/fd1bc699-f72e-4e12-b2f0-b0958bbeb080
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "PlaceOrder" of the domain language "Order". */
const command: CommandContract = #{
  id: "fd1bc699-f72e-4e12-b2f0-b0958bbeb080",
  name: "PlaceOrder",
  language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
  languageName: "Order",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
  restDecidedBy: "user",
};

model input {
  customerReference?: string;
  lines: OrderLine[];
  shippingAddress: OrderAddress;
  totalAmount: int64;
  currency: string;
}

model computed {}

model output {
  order: Order;
}

model `context` {}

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

enum OrderStatus {
  Open: "open",
  Canceled: "canceled",
  Closed: "closed",
}
