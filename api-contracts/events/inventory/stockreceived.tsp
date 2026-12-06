// m1spec-artifact: event ca80cc28-e3d5-4d38-8fed-a88de86b4ebb/f3618800-f351-4487-a15e-36a3abe03fe0
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "StockReceived" of the domain language "Inventory". */
const event: EventContract = #{
  id: "f3618800-f351-4487-a15e-36a3abe03fe0",
  name: "StockReceived",
  language: "ca80cc28-e3d5-4d38-8fed-a88de86b4ebb",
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
