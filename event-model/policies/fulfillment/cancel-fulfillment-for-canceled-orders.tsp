// m1spec-artifact: policy 1182cf38-fd3c-4780-b718-8865b1e88e2d/933a6a0d-37f3-457d-9c1a-8989e14f826d
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Cancel fulfillment for canceled orders". */
const policy: PolicyRules = #{
  id: "933a6a0d-37f3-457d-9c1a-8989e14f826d",
  name: "Cancel fulfillment for canceled orders",
  language: "1182cf38-fd3c-4780-b718-8865b1e88e2d",
  languageName: "Fulfillment",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "0cb14925-c34b-4bfb-8f7a-73935341cedb",
          command: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
          commandName: "CancelFulfillment",
          description: "When an order is canceled, cancel its fulfillment.",
        },
      ],
    },
  ],
};
