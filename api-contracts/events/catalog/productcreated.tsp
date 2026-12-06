// m1spec-artifact: event 906514fd-6a67-4f87-90e7-0e94cc90c14c/afa4ad34-7187-453b-a1b5-082fb3ef9f8a
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "ProductCreated" of the domain language "Catalog". */
const event: EventContract = #{
  id: "afa4ad34-7187-453b-a1b5-082fb3ef9f8a",
  name: "ProductCreated",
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
  type: string = "Catalog.ProductCreated";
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
