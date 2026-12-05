// m1spec-artifact: command 73b46ca1-532f-4b67-bdf5-60b0a0273621/a06e94fa-d0cb-45b3-ab04-da958135e7bc
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ReceiveStock" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "a06e94fa-d0cb-45b3-ab04-da958135e7bc",
  name: "ReceiveStock",
  language: "73b46ca1-532f-4b67-bdf5-60b0a0273621",
  languageName: "Inventory",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/stock/{variantReference}/receive",
  },
  restDecidedBy: "user",
};

model input {
  variantReference: string;
  locationReference: string;
  quantity: int32;
}

model computed {}

model output {
  stock: InventoryStock;
}

model `context` {}

model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}
