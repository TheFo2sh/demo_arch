// m1spec-artifact: event 906514fd-6a67-4f87-90e7-0e94cc90c14c/28b8c2af-d1f5-446a-833e-f9ceef98e2ce
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ProductPublished" of the domain language "Catalog". */
const event: EventContract = #{
  id: "28b8c2af-d1f5-446a-833e-f9ceef98e2ce",
  name: "ProductPublished",
  language: "906514fd-6a67-4f87-90e7-0e94cc90c14c",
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
