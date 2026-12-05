// m1spec-artifact: policy 8bb762d2-fa06-40c4-aea2-adc926b8f81e/cff374ed-595f-4249-82c6-71b4375df614
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Pay back requested refunds". */
const policy: PolicyRules = #{
  id: "cff374ed-595f-4249-82c6-71b4375df614",
  name: "Pay back requested refunds",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  reactions: #[
    #{
      event: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
      rules: #[
        #{
          id: "6069ce6c-6c8e-4778-af5d-92a5ad2ea732",
          command: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
          commandName: "RefundCharge",
          description: "When a refund is requested, ask the payment provider to refund the charge.",
        },
      ],
    },
  ],
};
