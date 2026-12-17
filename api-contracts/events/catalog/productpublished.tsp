// m1spec-artifact: event eaf78607-64e9-43fc-b24a-3f9a5fc160ed/28b8c2af-d1f5-446a-833e-f9ceef98e2ce
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ProductPublished" of the domain language "Catalog". */
const event: EventContract = #{
  id: "28b8c2af-d1f5-446a-833e-f9ceef98e2ce",
  name: "ProductPublished",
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
  type: string = "Catalog.ProductPublished";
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
