// m1spec-artifact: event 73b46ca1-532f-4b67-bdf5-60b0a0273621/f4f0f9a7-3bc4-4fdd-8b1f-fe91c3adaa00
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "StockReservationConsumed" of the domain language "Inventory". */
const event: EventContract = #{
  id: "f4f0f9a7-3bc4-4fdd-8b1f-fe91c3adaa00",
  name: "StockReservationConsumed",
  language: "73b46ca1-532f-4b67-bdf5-60b0a0273621",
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
