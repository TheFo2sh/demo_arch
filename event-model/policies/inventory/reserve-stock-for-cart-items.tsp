// m1spec-artifact: policy b0619dc4-8ffa-460f-9b72-210378ff7625/06a1e287-63dd-4d37-a00d-b619da168af3
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Reserve stock for cart items". */
const policy: PolicyRules = #{
  id: "06a1e287-63dd-4d37-a00d-b619da168af3",
  name: "Reserve stock for cart items",
  language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
  languageName: "Inventory",
  reactions: #[
    #{
      event: "9dac36f2-c561-4c76-9b1f-450b837b68dd",
      rules: #[
        #{
          id: "713adc28-2c3a-4efd-9413-a826b1b5b3c8",
          command: "51a18650-4d06-4c10-be53-a1945a2082cf",
          commandName: "ReserveStock",
        },
      ],
    },
  ],
};
