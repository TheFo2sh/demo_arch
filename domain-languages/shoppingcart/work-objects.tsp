// m1spec-artifact: workObjects 7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c
import "../../m1spec/main.tsp";

using M1Spec;

/** The work objects of the domain language "ShoppingCart", as TypeSpec models. */
const workObjects: WorkObjectSchema = #{
  language: "7fd31af7-0ed5-46f3-b3f1-0b10aed5e79c",
  languageName: "ShoppingCart",
};

@workObject("24667bd8-6315-4b4a-952f-da962a59924c")
@icon("/iconify/mdi/cart-outline.svg")
model ShoppingCart {
  items: CartItem[];
  currency: string;
  subtotal: int64;
  status: CartStatus;
  customerReference?: string;
  expiresAt?: utcDateTime;
}

@workObject("0f1f1171-d1d7-442b-9fad-8094415d99a2")
@icon("/iconify/mdi/cart-plus.svg")
model CartItem {
  variantReference: string;
  productTitle: string;
  variantDescription?: string;
  sku?: string;
  unitPrice: int64;
  quantity: int32;
}

enum CartStatus {
  Active: "active",
  Converted: "converted",
  Abandoned: "abandoned",
}
