// m1spec-artifact: command 80cd6a51-7095-4fcf-81f6-c7ec05e2e5eb/93d9093e-6b77-4427-8791-b8ca8ebb2526
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ReleaseStockReservation" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
  name: "ReleaseStockReservation",
  language: "80cd6a51-7095-4fcf-81f6-c7ec05e2e5eb",
  languageName: "Inventory",
  rest: #{
    enabled: false,
    method: "POST",
    url: "/stock-reservations/{stockReservationId}/release",
  },
  restDecidedBy: "user",
};

model input {
  stockReservationId: string;
}

model computed {
  status: StockReservationStatus;
}

model output {
  reservation: StockReservation;
}

model `context` {}

enum StockReservationStatus {
  reserved,
  released,
  consumed,
  expired,
}

/** A reservation of a quantity of a product variant at a location that can be released, consumed, or expire. */
model StockReservation {
  @format("uuid") stockReservationId: string;
  orderId: string;
  productVariantId: string;
  locationId: string;
  quantity: int32;
  status: StockReservationStatus;
}
