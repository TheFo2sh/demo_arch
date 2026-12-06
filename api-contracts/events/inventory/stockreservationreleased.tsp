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
    body: "{\"reservation\":{\"stockReservationId\":\"80f54bc8-b93f-42e6-9898-88e6fdd823c1\",\"orderId\":\"4e8f9e39-86a5-445b-8af8-40d2fbc9c9ad\",\"productVariantId\":\"5d04a004-3e4d-46b1-83cc-01df3c509542\",\"locationId\":\"d1465b7e-4a5d-4821-9cd6-557d0f465cb8\",\"quantity\":1,\"status\":\"released\"}}",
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
