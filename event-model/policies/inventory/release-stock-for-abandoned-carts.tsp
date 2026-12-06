// m1spec-artifact: policy b0619dc4-8ffa-460f-9b72-210378ff7625/d92941f2-e633-4506-be60-0a4423106b74
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Release stock for abandoned carts". */
const policy: PolicyRules = #{
  id: "d92941f2-e633-4506-be60-0a4423106b74",
  name: "Release stock for abandoned carts",
  language: "b0619dc4-8ffa-460f-9b72-210378ff7625",
  languageName: "Inventory",
  reactions: #[
    #{
      event: "ae6770c5-f955-46e6-b8e7-53c33eafb407",
      rules: #[
        #{
          id: "3458ef5b-9c0e-418d-99b9-17dfd7d2844a",
          command: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          commandName: "ReleaseStockReservation",
        },
      ],
    },
  ],
};
