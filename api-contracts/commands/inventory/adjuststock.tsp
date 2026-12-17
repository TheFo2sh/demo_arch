// m1spec-artifact: command c9e26b59-0171-445b-b29e-dd67eb23256b/c40b4bf6-fb50-4e4b-9d2d-b50564e776bc
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "AdjustStock" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "c40b4bf6-fb50-4e4b-9d2d-b50564e776bc",
  name: "AdjustStock",
  language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
  languageName: "Inventory",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/stock/{variantReference}/adjust",
  },
  restDecidedBy: "user",
};

model input {
  variantReference: string;
  locationReference: string;
  quantityChange: int32;
  reason: InventoryAdjustmentReason;
}

model computed {}

model output {
  stock: InventoryStock;
}

model `context` {}

enum InventoryAdjustmentReason {
  Received: "received",
  Damaged: "damaged",
  Correction: "correction",
  Other: "other",
}

model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}
