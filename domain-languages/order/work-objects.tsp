// m1spec-artifact: workObjects aadddaec-8517-4722-bfec-47f5bb0b1c14
import "../../m1spec/main.tsp";

using M1Spec;

/** The work objects of the domain language "Order", as TypeSpec models. */
const workObjects: WorkObjectSchema = #{
  language: "aadddaec-8517-4722-bfec-47f5bb0b1c14",
  languageName: "Order",
};

/** A customer commitment to purchase goods, which the customer can cancel and view by status. */
@workObject("21e58e27-7cc8-4d43-ada6-1438017373f6")
@icon("/iconify/mdi/clipboard-list-outline.svg")
model Order {
  @format("uuid") orderId: string;
  customerId: string;
  orderLines: OrderLine[];
  deliveryAddress: OrderAddress;
  status: OrderStatus;
}

/** A product variant and quantity included as part of an Order. */
@workObject("0c44acd4-9f0f-4f7a-8054-df208f558e96")
@icon("/iconify/mdi/package-variant-closed.svg")
model OrderLine {
  productVariantId: string;
  quantity: int32;
}

/** The delivery address recorded for an Order. */
@workObject("537e4f2e-16bd-4f82-a804-3d71923fa230")
@icon("/iconify/mdi/map-marker-outline.svg")
model OrderAddress {}

enum OrderStatus {
  placed,
  canceled,
  closed,
}
