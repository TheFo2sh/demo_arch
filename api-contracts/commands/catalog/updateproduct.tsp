// m1spec-artifact: command eaf78607-64e9-43fc-b24a-3f9a5fc160ed/a23f1eae-5c65-4fe1-906a-5a721e598d47
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "UpdateProduct" of the domain language "Catalog". */
const command: CommandContract = #{
  id: "a23f1eae-5c65-4fe1-906a-5a721e598d47",
  name: "UpdateProduct",
  language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
  languageName: "Catalog",
  rest: #{
    enabled: true,
    method: "PUT",
    url: "/products/{productId}",
  },
  restDecidedBy: "user",
};

model input {
  productId: string;
  title?: string;
  description?: string;
  category?: string;
  tags?: string[];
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
