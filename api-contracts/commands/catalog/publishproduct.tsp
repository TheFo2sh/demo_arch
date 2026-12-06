// m1spec-artifact: command 906514fd-6a67-4f87-90e7-0e94cc90c14c/af904420-9195-4ab2-9cda-a55e1d22ec8c
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "PublishProduct" of the domain language "Catalog". */
const command: CommandContract = #{
  id: "af904420-9195-4ab2-9cda-a55e1d22ec8c",
  name: "PublishProduct",
  language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
  languageName: "Catalog",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/products/{productId}/publish",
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
