// m1spec-artifact: event eaf78607-64e9-43fc-b24a-3f9a5fc160ed/71778b74-0088-4d78-ad05-bdccc7547a94
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ProductArchived" of the domain language "Catalog". */
const event: EventContract = #{
  id: "71778b74-0088-4d78-ad05-bdccc7547a94",
  name: "ProductArchived",
  language: "eaf78607-64e9-43fc-b24a-3f9a5fc160ed",
  languageName: "Catalog",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Catalog.ProductArchived";
  source: string = "/products";
  data: EventData;
}

model EventData {
  product: Product;
}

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
