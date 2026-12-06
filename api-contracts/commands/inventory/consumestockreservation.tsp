// m1spec-artifact: command ca80cc28-e3d5-4d38-8fed-a88de86b4ebb/4581b216-93ec-498b-a2e1-2f5cf7705425
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ConsumeStockReservation" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "4581b216-93ec-498b-a2e1-2f5cf7705425",
  name: "ConsumeStockReservation",
  language: "ca80cc28-e3d5-4d38-8fed-a88de86b4ebb",
  languageName: "Inventory",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
  restDecidedBy: "user",
};

model input {
  reservationReference: string;
}

model computed {}

model output {
  reservation: StockReservation;
}

model `context` {}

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
