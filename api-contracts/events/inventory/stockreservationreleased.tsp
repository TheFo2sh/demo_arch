// m1spec-artifact: event 80cd6a51-7095-4fcf-81f6-c7ec05e2e5eb/d8a4bebb-ea68-433e-a5b7-5f9cde27c97c
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "StockReservationReleased" of the domain language "Inventory". */
const event: EventContract = #{
  id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
  name: "StockReservationReleased",
  language: "80cd6a51-7095-4fcf-81f6-c7ec05e2e5eb",
  languageName: "Inventory",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{\"reservation\":{\"variantReference\":\"VAR-1001\",\"locationReference\":\"LOC-1\",\"reference\":\"RES-1001\",\"quantity\":1,\"status\":\"released\"}}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Inventory.StockReservationReleased";
  source: string;
  data: EventData;
}

model EventData {
  reservation: StockReservation;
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

enum ReservationStatus {
  Active: "active",
  Released: "released",
  Expired: "expired",
  Consumed: "consumed",
}
