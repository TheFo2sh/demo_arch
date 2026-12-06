// m1spec-artifact: command 906514fd-6a67-4f87-90e7-0e94cc90c14c/62f9e8a8-ac8f-46a8-b85f-878aa47e6f56
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListPublishedProducts" of the domain language "Catalog". */
const command: CommandContract = #{
  id: "62f9e8a8-ac8f-46a8-b85f-878aa47e6f56",
  name: "ListPublishedProducts",
  language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
  languageName: "Catalog",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/products/published",
  },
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
