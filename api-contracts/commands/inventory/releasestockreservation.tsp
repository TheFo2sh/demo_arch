// m1spec-artifact: command 73b46ca1-532f-4b67-bdf5-60b0a0273621/93d9093e-6b77-4427-8791-b8ca8ebb2526
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ReleaseStockReservation" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
  name: "ReleaseStockReservation",
  language: "73b46ca1-532f-4b67-bdf5-60b0a0273621",
  languageName: "Inventory",
  rest: #{
    enabled: false,
    method: "POST",
    url: "/stock-reservations/{reference}/release",
  },
  restDecidedBy: "user",
};

model input {
  reference: string;
}

model computed {
  status: ReservationStatus;
}

model output {
  reservation: StockReservation;
}

model `context` {}

enum ReservationStatus {
  Active: "active",
  Released: "released",
  Expired: "expired",
  Consumed: "consumed",
}

/** A reservation of a quantity of a product variant at a location that can be released, consumed, or expire. */
model StockReservation {
  variantReference: string;
  locationReference: string;
  reference: string;
  quantity: int32;
  status: ReservationStatus;
  expiresAt?: utcDateTime;
}
