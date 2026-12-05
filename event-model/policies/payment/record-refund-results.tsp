// m1spec-artifact: policy de1bf796-63df-48fe-b3ee-1888f29aa8aa/abbc011f-a80f-43e7-9b65-e9737b8b4253
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Record refund results". */
const policy: PolicyRules = #{
  id: "abbc011f-a80f-43e7-9b65-e9737b8b4253",
  name: "Record refund results",
  language: "de1bf796-63df-48fe-b3ee-1888f29aa8aa",
  languageName: "Payment",
  reactions: #[
    #{
      event: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
      rules: #[
        #{
          id: "83e98184-0e18-4772-8ab7-f190d1195672",
          command: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          commandName: "RecordRefund",
          description: "When the provider refunds a charge, record the refund as succeeded.",
        },
      ],
    },
    #{
      event: "f5f255f5-16a1-4953-8b8f-52403fff4830",
      rules: #[
        #{
          id: "2df86d28-2d45-4f23-95ae-1545236d7db1",
          command: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          commandName: "RecordRefund",
          description: "When the provider declines a refund, record the refund as failed.",
        },
      ],
    },
  ],
};
