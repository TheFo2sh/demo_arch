// m1spec-artifact: command 906514fd-6a67-4f87-90e7-0e94cc90c14c/2793eee1-d4e9-4158-842c-9c2c69a7f1a2
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ArchiveProduct" of the domain language "Catalog". */
const command: CommandContract = #{
  id: "2793eee1-d4e9-4158-842c-9c2c69a7f1a2",
  name: "ArchiveProduct",
  language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
  languageName: "Catalog",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
};

model input {
  productId: string;
}

model computed {}

model output {
  product: Product;
}

model `context` {}

model Product {
  title: string;
  description?: string;
  category?: string;
  tags: string[];
  status: ProductStatus;
  variants: ProductVariant[];
}

enum ProductStatus {
  Draft: "draft",
  Active: "active",
  Archived: "archived",
}

model ProductVariant {
  sku?: string;
  optionValues: VariantOption[];
  price: ProductPrice;
  status: ProductVariantStatus;
}

model VariantOption {
  name: string;
  value: string;
}

model ProductPrice {
  amount: int64;
  currency: string;
}

enum ProductVariantStatus {
  Active: "active",
  Inactive: "inactive",
}
