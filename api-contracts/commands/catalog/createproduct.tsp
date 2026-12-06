// m1spec-artifact: command 906514fd-6a67-4f87-90e7-0e94cc90c14c/2476e517-7ab1-4885-954d-b547841cce5e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CreateProduct" of the domain language "Catalog". */
const command: CommandContract = #{
  id: "2476e517-7ab1-4885-954d-b547841cce5e",
  name: "CreateProduct",
  language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
  languageName: "Catalog",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/products",
  },
};

model input {
  title: string;
  description?: string;
  category?: string;
  variants: ProductVariant[];
}

model computed {}

model output {
  product: Product;
}

model `context` {}

model ProductVariant {
  sku?: string;
  optionValues: VariantOption[];
  price: ProductPrice;
  status: ProductVariantStatus;
}

model Product {
  title: string;
  description?: string;
  category?: string;
  tags: string[];
  status: ProductStatus;
  variants: ProductVariant[];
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

enum ProductStatus {
  Draft: "draft",
  Active: "active",
  Archived: "archived",
}
