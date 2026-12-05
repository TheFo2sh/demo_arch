// m1spec-artifact: command 7d1d580d-ad87-4600-a420-422f5ba91f4b/3b4c7ffc-ce2e-44f6-93fd-1a0025de9100
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewStockLevels" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "3b4c7ffc-ce2e-44f6-93fd-1a0025de9100",
  name: "ViewStockLevels",
  language: "7d1d580d-ad87-4600-a420-422f5ba91f4b",
  languageName: "Inventory",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/stock",
  },
};

model input {
  variantReference?: string;
  locationReference?: string;
}

model computed {}

model output {
  stocks: InventoryStock[];
}

model `context` {}

model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}
