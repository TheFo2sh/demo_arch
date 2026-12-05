// m1spec-artifact: command 7d1d580d-ad87-4600-a420-422f5ba91f4b/93d9093e-6b77-4427-8791-b8ca8ebb2526
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ReleaseStockReservation" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
  name: "ReleaseStockReservation",
  language: "7d1d580d-ad87-4600-a420-422f5ba91f4b",
  languageName: "Inventory",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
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
