// m1spec-artifact: policy 720135b0-8a9e-4faf-b821-3c8d78db6777/933a6a0d-37f3-457d-9c1a-8989e14f826d
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Cancel fulfillment for canceled orders". */
const policy: PolicyRules = #{
  id: "933a6a0d-37f3-457d-9c1a-8989e14f826d",
  name: "Cancel fulfillment for canceled orders",
  language: "720135b0-8a9e-4faf-b821-3c8d78db6777",
  languageName: "Fulfillment",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "43d384cb-b35b-4ab1-a6d3-0a8eae4f6723",
          command: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
          commandName: "CancelFulfillment",
          description: "When an order is canceled, cancel its fulfillment.",
        },
      ],
    },
  ],
};
