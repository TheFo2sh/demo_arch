// m1spec-artifact: policy c9e26b59-0171-445b-b29e-dd67eb23256b/06a1e287-63dd-4d37-a00d-b619da168af3
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Reserve stock for cart items". */
const policy: PolicyRules = #{
  id: "06a1e287-63dd-4d37-a00d-b619da168af3",
  name: "Reserve stock for cart items",
  language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
  languageName: "Inventory",
  reactions: #[
    #{
      event: "9dac36f2-c561-4c76-9b1f-450b837b68dd",
      rules: #[
        #{
          id: "8f3f1cc3-5efe-47f2-a3d0-23b400544055",
          command: "51a18650-4d06-4c10-be53-a1945a2082cf",
          commandName: "ReserveStock",
        },
      ],
    },
  ],
};
