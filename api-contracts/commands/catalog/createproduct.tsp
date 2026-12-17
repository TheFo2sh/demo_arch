// m1spec-artifact: command eaf78607-64e9-43fc-b24a-3f9a5fc160ed/2476e517-7ab1-4885-954d-b547841cce5e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CreateProduct" of the domain language "Catalog". */
const command: CommandContract = #{
  id: "2476e517-7ab1-4885-954d-b547841cce5e",
  name: "CreateProduct",
  language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
  languageName: "Catalog",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/products",
  },
  restDecidedBy: "user",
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
