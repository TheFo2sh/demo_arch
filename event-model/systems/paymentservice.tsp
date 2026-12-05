// m1spec-artifact: systemColumn ab4e4d67-c85b-41c4-946d-78cc67e38883
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "PaymentService", story by story. */
const system: SystemColumns = #{
  id: "ab4e4d67-c85b-41c4-946d-78cc67e38883",
  name: "PaymentService",
  stories: #[
    #{
      story: "7884b18d-2de1-4b76-9722-c8622ef915dc",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          name: "CancelPayment",
        },
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "14acfab0-aa76-431f-a754-c276b43cd742",
          name: "RefundPayment",
        },
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          name: "RecordRefund",
        },
      ],
      policies: #[
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "9632c4b8-1e27-46ff-87a2-d7f38d30f5de",
          name: "Cancel or refund payment for canceled orders",
        },
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "abbc011f-a80f-43e7-9b65-e9737b8b4253",
          name: "Record refund results",
        },
      ],
      events: #[
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
          name: "PaymentCanceled",
        },
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
          name: "RefundRequested",
        },
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "2249075a-6f33-42db-b409-b08f23842faf",
          name: "RefundSucceeded",
        },
        #{
          language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
          id: "a56fc404-1b75-4551-a56a-84cf28910d42",
          name: "RefundFailed",
        },
      ],
    },
  ],
};
