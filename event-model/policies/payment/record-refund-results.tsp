// m1spec-artifact: policy 8bb762d2-fa06-40c4-aea2-adc926b8f81e/abbc011f-a80f-43e7-9b65-e9737b8b4253
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Record refund results". */
const policy: PolicyRules = #{
  id: "abbc011f-a80f-43e7-9b65-e9737b8b4253",
  name: "Record refund results",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  reactions: #[
    #{
      event: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
      rules: #[
        #{
          id: "7ba508a6-7dc3-45c2-914d-2ba73584cf7e",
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
          id: "ba055c0b-4a00-4706-8361-c6d44ce1003e",
          command: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          commandName: "RecordRefund",
          description: "When the provider declines a refund, record the refund as failed.",
        },
      ],
    },
  ],
};
