// m1spec-artifact: policy 8b3606a6-779d-44ba-8bb6-853907d5ad14/e4071a82-13d9-4cc5-ae1c-a7bc5545aa0f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Void canceled authorizations". */
const policy: PolicyRules = #{
  id: "e4071a82-13d9-4cc5-ae1c-a7bc5545aa0f",
  name: "Void canceled authorizations",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  reactions: #[
    #{
      event: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
      rules: #[
        #{
          id: "033e9888-0f4a-4709-b7d2-574501389946",
          command: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
          commandName: "VoidAuthorization",
        },
      ],
    },
  ],
};
