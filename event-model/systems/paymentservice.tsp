// m1spec-artifact: systemColumn ab4e4d67-c85b-41c4-946d-78cc67e38883
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "PaymentService", story by story. */
const system: SystemColumns = #{
  id: "ab4e4d67-c85b-41c4-946d-78cc67e38883",
  name: "PaymentService",
  stories: #[
    #{
      story: "10881f44-38e3-4caf-a09f-ccbb6581ae08",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          name: "CancelPayment",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "14acfab0-aa76-431f-a754-c276b43cd742",
          name: "RefundPayment",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          name: "RecordRefund",
        },
      ],
      policies: #[
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "9632c4b8-1e27-46ff-87a2-d7f38d30f5de",
          name: "Cancel or refund payment for canceled orders",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "abbc011f-a80f-43e7-9b65-e9737b8b4253",
          name: "Record refund results",
        },
      ],
      events: #[
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
          name: "PaymentCanceled",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
          name: "RefundRequested",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "2249075a-6f33-42db-b409-b08f23842faf",
          name: "RefundSucceeded",
        },
        #{
          language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
          id: "a56fc404-1b75-4551-a56a-84cf28910d42",
          name: "RefundFailed",
        },
      ],
    },
  ],
};
