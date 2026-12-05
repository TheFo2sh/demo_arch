// m1spec-artifact: policy 8b3606a6-779d-44ba-8bb6-853907d5ad14/abbc011f-a80f-43e7-9b65-e9737b8b4253
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Record refund results". */
const policy: PolicyRules = #{
  id: "abbc011f-a80f-43e7-9b65-e9737b8b4253",
  name: "Record refund results",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  reactions: #[
    #{
      event: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
      rules: #[
        #{
          id: "f6295ff3-9d26-4514-820e-78495d039a1d",
          command: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          commandName: "RecordRefund",
        },
      ],
    },
    #{
      event: "f5f255f5-16a1-4953-8b8f-52403fff4830",
      rules: #[
        #{
          id: "eab81deb-3323-411a-ae49-03bb4d6f57e2",
          command: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          commandName: "RecordRefund",
        },
      ],
    },
  ],
};
