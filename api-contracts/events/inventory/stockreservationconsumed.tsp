// m1spec-artifact: event 7d1d580d-ad87-4600-a420-422f5ba91f4b/f4f0f9a7-3bc4-4fdd-8b1f-fe91c3adaa00
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "StockReservationConsumed" of the domain language "Inventory". */
const event: EventContract = #{
  id: "f4f0f9a7-3bc4-4fdd-8b1f-fe91c3adaa00",
  name: "StockReservationConsumed",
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
  type: string = "Inventory.StockReservationConsumed";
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
