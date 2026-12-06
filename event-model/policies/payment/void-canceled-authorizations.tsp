// m1spec-artifact: policy 8bb762d2-fa06-40c4-aea2-adc926b8f81e/e4071a82-13d9-4cc5-ae1c-a7bc5545aa0f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Void canceled authorizations". */
const policy: PolicyRules = #{
  id: "e4071a82-13d9-4cc5-ae1c-a7bc5545aa0f",
  name: "Void canceled authorizations",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  reactions: #[
    #{
      event: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
      rules: #[
        #{
          id: "b8d3d1a9-7be1-43cd-b9c2-eab024e620ec",
          command: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
          commandName: "VoidAuthorization",
          description: "When a payment is canceled, void its provider authorization.",
        },
      ],
    },
  ],
};
