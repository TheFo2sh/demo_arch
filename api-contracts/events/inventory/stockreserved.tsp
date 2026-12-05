// m1spec-artifact: event 7d1d580d-ad87-4600-a420-422f5ba91f4b/fcdbe63d-2966-4617-80f4-b75897c32ac5
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "StockReserved" of the domain language "Inventory". */
const event: EventContract = #{
  id: "fcdbe63d-2966-4617-80f4-b75897c32ac5",
  name: "StockReserved",
  language: "7d1d580d-ad87-4600-a420-422f5ba91f4b",
  languageName: "Inventory",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Inventory.StockReserved";
  source: string = "/inventory/reservations";
  data: EventData;
}

model EventData {
  reservation: StockReservation;
}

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
