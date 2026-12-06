// m1spec-artifact: policy 3f38fba9-df90-4e90-a85c-f90a2f9008ec/cff374ed-595f-4249-82c6-71b4375df614
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Pay back requested refunds". */
const policy: PolicyRules = #{
  id: "cff374ed-595f-4249-82c6-71b4375df614",
  name: "Pay back requested refunds",
  language: "3f38fba9-df90-4e90-a85c-f90a2f9008ec",
  languageName: "Payment",
  reactions: #[
    #{
      event: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
      rules: #[
        #{
          id: "96aeaeec-3687-4922-bded-595819668a67",
          command: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
          commandName: "RefundCharge",
          description: "When a refund is requested, ask the payment provider to refund the charge.",
        },
      ],
    },
  ],
};
