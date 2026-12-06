// m1spec-artifact: workObjects 720135b0-8a9e-4faf-b821-3c8d78db6777
import "../../m1spec/main.tsp";

using M1Spec;

/** The work objects of the domain language "Fulfillment", as TypeSpec models. */
const workObjects: WorkObjectSchema = #{
  language: "720135b0-8a9e-4faf-b821-3c8d78db6777",
  languageName: "Fulfillment",
};

/** The preparation and delivery of items from a customer order. */
@workObject("8bada9b5-2643-40b9-b887-56059b777614")
@icon("/iconify/mdi/truck-delivery-outline.svg")
model Fulfillment {
  @format("uuid") fulfillmentId: string;
  orderId: string;
  fulfillmentLines: FulfillmentLine[];
  status: FulfillmentStatus;
}

/** A quantity from an order line included in a Fulfillment. */
@workObject("4cde87dc-238e-4df6-9d69-5f214849dc28")
@icon("/iconify/mdi/package-variant-closed.svg")
model FulfillmentLine {
  orderLineId: string;
  quantity: int32;
}

enum FulfillmentStatus {
  created,
  shipped,
  delivered,
  canceled,
}
