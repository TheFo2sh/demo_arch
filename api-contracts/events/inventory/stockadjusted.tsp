// m1spec-artifact: event 73b46ca1-532f-4b67-bdf5-60b0a0273621/0c71c5df-03ef-4286-bd7f-cd91f22312bf
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "StockAdjusted" of the domain language "Inventory". */
const event: EventContract = #{
  id: "0c71c5df-03ef-4286-bd7f-cd91f22312bf",
  name: "StockAdjusted",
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
  type: string = "Inventory.StockAdjusted";
  source: string = "/inventory";
  data: EventData;
}

model EventData {
  stock: InventoryStock;
  quantityChange: int32;
  reason: InventoryAdjustmentReason;
}

model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}

enum InventoryAdjustmentReason {
  Received: "received",
  Damaged: "damaged",
  Correction: "correction",
  Other: "other",
}
