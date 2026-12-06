// m1spec-artifact: command b0619dc4-8ffa-460f-9b72-210378ff7625/3b4c7ffc-ce2e-44f6-93fd-1a0025de9100
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewStockLevels" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "3b4c7ffc-ce2e-44f6-93fd-1a0025de9100",
  name: "ViewStockLevels",
  language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
  languageName: "Inventory",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/stock",
  },
  restDecidedBy: "user",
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
