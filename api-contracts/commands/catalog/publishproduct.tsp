// m1spec-artifact: command eaf78607-64e9-43fc-b24a-3f9a5fc160ed/af904420-9195-4ab2-9cda-a55e1d22ec8c
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "PublishProduct" of the domain language "Catalog". */
const command: CommandContract = #{
  id: "af904420-9195-4ab2-9cda-a55e1d22ec8c",
  name: "PublishProduct",
  language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
  languageName: "Catalog",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/products/{productId}/publish",
  },
  restDecidedBy: "user",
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
