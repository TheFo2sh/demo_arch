// m1spec-artifact: workObjects 73b46ca1-532f-4b67-bdf5-60b0a0273621
import "../../m1spec/main.tsp";

using M1Spec;

/** The work objects of the domain language "Inventory", as TypeSpec models. */
const workObjects: WorkObjectSchema = #{
  language: "73b46ca1-532f-4b67-bdf5-60b0a0273621",
  languageName: "Inventory",
};

/** Stock quantities for a product variant at a location. */
@workObject("a4406fb5-9aee-49d1-a3c4-d9bd8d10e987")
@icon("/iconify/mdi/package-variant.svg")
model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}

/** A reservation of a quantity of a product variant at a location that can be released, consumed, or expire. */
@workObject("48d7d33b-189d-4856-ae63-de6df67a1fc8")
@icon("/iconify/mdi/package-variant-closed-check.svg")
model StockReservation {
  variantReference: string;
  locationReference: string;
  reference: string;
  quantity: int32;
  status: ReservationStatus;
  expiresAt?: utcDateTime;
}

enum ReservationStatus {
  Active: "active",
  Released: "released",
  Expired: "expired",
  Consumed: "consumed",
}

enum InventoryAdjustmentReason {
  Received: "received",
  Damaged: "damaged",
  Correction: "correction",
  Other: "other",
}
