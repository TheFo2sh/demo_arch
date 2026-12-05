// m1spec-artifact: command 73b46ca1-532f-4b67-bdf5-60b0a0273621/3b4c7ffc-ce2e-44f6-93fd-1a0025de9100
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ViewStockLevels" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "3b4c7ffc-ce2e-44f6-93fd-1a0025de9100",
  name: "ViewStockLevels",
  language: "73b46ca1-532f-4b67-bdf5-60b0a0273621",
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
