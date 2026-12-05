// m1spec-artifact: domainLanguage 8bb762d2-fa06-40c4-aea2-adc926b8f81e
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "Payment". */
const domainLanguage: DomainLanguage = #{
  id: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  name: "Payment",
  description: "Authorizing, capturing, and refunding customer payments.",
  icon: "/iconify/mdi/credit-card-plus-outline.svg",
  color: "#000000",
  workObjects: #[
    #{
      id: "ae237997-1113-4fd8-89c7-0f1114136289",
      name: "Payment",
      description: "A customer payment that may be authorized, captured, canceled, or refunded.",
      icon: "/iconify/mdi/credit-card-clock-outline.svg",
    },
    #{
      id: "b15cf9e9-7f21-4e79-bb67-cf2ffcfd1993",
      name: "PaymentMethod",
      description: "The type and optional display name of the method used for a Payment.",
      icon: "/iconify/mdi/credit-card-outline.svg",
    },
    #{
      id: "09fe9f5c-2b0a-4341-8001-8c7e0a9679da",
      name: "PaymentAttempt",
      description: "A recorded attempt to process a Payment.",
      icon: "/iconify/mdi/swap-horizontal-circle-outline.svg",
    },
    #{
      id: "faff01fc-36df-4686-b3a2-0178197c1649",
      name: "Refund",
      description: "A requested or recorded repayment of money for a Payment.",
      icon: "/iconify/mdi/cash-refund.svg",
    },
    #{
      id: "94a987cf-1edc-4570-bd49-0f924f4a3672",
      name: "Charge",
      description: "The provider's own record of an authorization on a payment method, including what it authorizes, captures, refunds, and voids.",
      icon: "/iconify/mdi/bank-outline.svg",
    },
  ],
  actors: #[
    #{
      id: "9b9f64dd-a52d-43aa-bc8f-3dd4bf9962c6",
      name: "Payer",
      icon: "/iconify/mdi/account-outline.svg",
      type: "human",
    },
    #{
      id: "ab4e4d67-c85b-41c4-946d-78cc67e38883",
      name: "PaymentService",
      icon: "/iconify/mdi/store-cog-outline.svg",
      type: "internalSystem",
    },
    #{
      id: "1343d57f-c51f-4e91-8dd9-fc687cc85f4d",
      name: "PaymentProvider",
      icon: "/iconify/mdi/bank-transfer.svg",
      type: "externalSystem",
    },
  ],
  commands: #[
    #{
      id: "c71e54e6-9bc2-4650-809d-a2ec8774166f",
      name: "InitiatePayment",
      description: "The payer starts paying for an order.",
      icon: "/iconify/mdi/credit-card-plus-outline.svg",
    },
    #{
      id: "ab32ebe2-ce99-4cdc-8e5c-54906baf150e",
      name: "RecordAuthorization",
      description: "Records the provider's answer to an authorization: the payment is authorized, or it failed.",
      icon: "/iconify/mdi/credit-card-check-outline.svg",
    },
    #{
      id: "f20d3817-8b18-4b0d-85ee-0887022ad649",
      name: "RecordCapture",
      description: "Records that the provider captured the authorized money.",
      icon: "/iconify/mdi/cash-check.svg",
    },
    #{
      id: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
      name: "CancelPayment",
      description: "Cancels a payment that was never completed.",
      icon: "/iconify/mdi/credit-card-remove-outline.svg",
    },
    #{
      id: "14acfab0-aa76-431f-a754-c276b43cd742",
      name: "RefundPayment",
      description: "The payer asks for money back on a captured payment.",
      icon: "/iconify/mdi/cash-refund.svg",
    },
    #{
      id: "81859837-4af9-4862-b1f7-3aabdd55d31a",
      name: "RecordRefund",
      description: "Records the provider's answer to a refund: it succeeded, or it failed.",
      icon: "/iconify/mdi/cash-sync.svg",
    },
    #{
      id: "2dd8484e-40ac-4983-ad4c-7e4410f49c66",
      name: "ViewPaymentStatus",
      description: "Where a payment stands, for the payer.",
      icon: "/iconify/mdi/credit-card-search-outline.svg",
      readModel: true,
    },
    #{
      id: "b190502f-6d8c-4039-bcb9-51a63c3e1f78",
      name: "ListAbandonedPayments",
      description: "The payments started but never completed - what the nightly sweep cancels.",
      icon: "/iconify/mdi/credit-card-clock-outline.svg",
      readModel: true,
    },
    #{
      id: "c8145aa6-09fd-44dd-9178-f6b22858b6bc",
      name: "AuthorizeCharge",
      description: "The provider authorizes a charge on the payment method.",
      icon: "/iconify/mdi/bank-check.svg",
    },
    #{
      id: "ae26bb25-83f7-422c-b75c-d294cd7e5b5a",
      name: "CaptureCharge",
      description: "The provider takes the authorized money.",
      icon: "/iconify/mdi/bank-transfer-in.svg",
    },
    #{
      id: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
      name: "RefundCharge",
      description: "The provider pays money of a captured charge back.",
      icon: "/iconify/mdi/bank-transfer-out.svg",
    },
    #{
      id: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
      name: "VoidAuthorization",
      description: "The provider releases an authorization that will never be captured.",
      icon: "/iconify/mdi/bank-remove.svg",
    },
  ],
  events: #[
    #{
      id: "8554aee7-4e7c-4e08-83a5-b96d678ff79e",
      name: "PaymentCreated",
      icon: "/iconify/mdi/credit-card-plus-outline.svg",
    },
    #{
      id: "1a690fc3-1154-4217-a046-b6261c466f95",
      name: "PaymentAuthorized",
      icon: "/iconify/mdi/credit-card-check-outline.svg",
    },
    #{
      id: "6469b0fc-70bb-4899-9329-febcf08311a1",
      name: "PaymentFailed",
      icon: "/iconify/mdi/credit-card-off-outline.svg",
    },
    #{
      id: "642d83f0-a683-4d16-a851-52ea7bc4e415",
      name: "PaymentCaptured",
      icon: "/iconify/mdi/cash-check.svg",
    },
    #{
      id: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
      name: "PaymentCanceled",
      icon: "/iconify/mdi/credit-card-remove-outline.svg",
    },
    #{
      id: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
      name: "RefundRequested",
      icon: "/iconify/mdi/cash-refund.svg",
    },
    #{
      id: "2249075a-6f33-42db-b409-b08f23842faf",
      name: "RefundSucceeded",
      icon: "/iconify/mdi/cash-check.svg",
    },
    #{
      id: "a56fc404-1b75-4551-a56a-84cf28910d42",
      name: "RefundFailed",
      icon: "/iconify/mdi/cash-remove.svg",
    },
    #{
      id: "fad8c998-8ec9-4c29-b7e5-e5304ae24468",
      name: "ChargeAuthorized",
      icon: "/iconify/mdi/bank-check.svg",
    },
    #{
      id: "499b4002-fc13-4c94-a36b-efebf04b5f4d",
      name: "ChargeDeclined",
      icon: "/iconify/mdi/bank-off.svg",
    },
    #{
      id: "44cdb9a1-e229-45ee-a979-a2040cfb7a0f",
      name: "ChargeCaptured",
      icon: "/iconify/mdi/bank-transfer-in.svg",
    },
    #{
      id: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
      name: "ChargeRefunded",
      icon: "/iconify/mdi/bank-transfer-out.svg",
    },
    #{
      id: "f5f255f5-16a1-4953-8b8f-52403fff4830",
      name: "RefundDeclined",
      icon: "/iconify/mdi/bank-minus.svg",
    },
    #{
      id: "0fd9ffe9-83bc-41c7-b386-ff919ce9781f",
      name: "AuthorizationVoided",
      icon: "/iconify/mdi/bank-remove.svg",
    },
  ],
  policies: #[
    #{
      id: "9632c4b8-1e27-46ff-87a2-d7f38d30f5de",
      name: "Cancel or refund payment for canceled orders",
      icon: "/iconify/mdi/gavel.svg",
    },
    #{
      id: "e4071a82-13d9-4cc5-ae1c-a7bc5545aa0f",
      name: "Void canceled authorizations",
      icon: "/iconify/mdi/gavel.svg",
    },
    #{
      id: "cff374ed-595f-4249-82c6-71b4375df614",
      name: "Pay back requested refunds",
      icon: "/iconify/mdi/gavel.svg",
    },
    #{
      id: "abbc011f-a80f-43e7-9b65-e9737b8b4253",
      name: "Record refund results",
      icon: "/iconify/mdi/gavel.svg",
    },
  ],
  triggers: #[],
  datastores: #[],
  template: #{
    repository: "https://github.com/TheFo2sh/OpenBusinessSpec",
    path: "DomainLanguages/Payment",
    templateId: "Payment",
    packageId: "M1Spec.DomainLanguages.Payment",
    version: "0.0.2",
    commitSha: "f512b0bf73a8a623682a1460e0fb5d1f2dc48138",
    importedAt: "2026-12-05T10:19:03.379Z",
  },
};
