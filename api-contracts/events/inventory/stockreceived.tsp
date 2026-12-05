// m1spec-artifact: event 73b46ca1-532f-4b67-bdf5-60b0a0273621/f3618800-f351-4487-a15e-36a3abe03fe0
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "StockReceived" of the domain language "Inventory". */
const event: EventContract = #{
  id: "f3618800-f351-4487-a15e-36a3abe03fe0",
  name: "StockReceived",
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
  type: string = "Inventory.StockReceived";
  source: string = "/inventory";
  data: EventData;
}

model EventData {
  stock: InventoryStock;
  quantity: int32;
}

model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}
