// m1spec-artifact: policy c9e26b59-0171-445b-b29e-dd67eb23256b/d92941f2-e633-4506-be60-0a4423106b74
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Release stock for abandoned carts". */
const policy: PolicyRules = #{
  id: "d92941f2-e633-4506-be60-0a4423106b74",
  name: "Release stock for abandoned carts",
  language: "c9e26b59-0171-445b-b29e-dd67eb23256b",
  languageName: "Inventory",
  reactions: #[
    #{
      event: "ae6770c5-f955-46e6-b8e7-53c33eafb407",
      rules: #[
        #{
          id: "d3c1c19a-1d18-42ef-9261-c44936e54519",
          command: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          commandName: "ReleaseStockReservation",
        },
      ],
    },
  ],
};
