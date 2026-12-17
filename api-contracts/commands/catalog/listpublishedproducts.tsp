// m1spec-artifact: command eaf78607-64e9-43fc-b24a-3f9a5fc160ed/62f9e8a8-ac8f-46a8-b85f-878aa47e6f56
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListPublishedProducts" of the domain language "Catalog". */
const command: CommandContract = #{
  id: "62f9e8a8-ac8f-46a8-b85f-878aa47e6f56",
  name: "ListPublishedProducts",
  language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
  languageName: "Catalog",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/products/published",
  },
  restDecidedBy: "user",
};

model input {
  category?: string;
}

model computed {}

model output {
  products: Product[];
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
