// m1spec-artifact: workObjects e104e90b-3197-4bd4-8606-d1b971fe2bc8
import "../../m1spec/main.tsp";

using M1Spec;

/** The work objects of the domain language "Inventory", as TypeSpec models. */
const workObjects: WorkObjectSchema = #{
  language: "e104e90b-3197-4bd4-8606-d1b971fe2bc8",
  languageName: "Inventory",
};

/** Stock quantities for a product variant at a location. */
@workObject("a4406fb5-9aee-49d1-a3c4-d9bd8d10e987")
@icon("/iconify/mdi/package-variant.svg")
model InventoryStock {
  @format("uuid") inventoryStockId: string;
  productVariantId: string;
  locationId: string;
  quantity: int32;
}

/** A reservation of a quantity of a product variant at a location that can be released, consumed, or expire. */
@workObject("48d7d33b-189d-4856-ae63-de6df67a1fc8")
@icon("/iconify/mdi/package-variant-closed-check.svg")
model StockReservation {
  @format("uuid") stockReservationId: string;
  orderId: string;
  productVariantId: string;
  locationId: string;
  quantity: int32;
  status: StockReservationStatus;
}

enum StockReservationStatus {
  reserved,
  released,
  consumed,
  expired,
}
