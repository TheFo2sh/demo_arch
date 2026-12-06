// m1spec-artifact: policy e104e90b-3197-4bd4-8606-d1b971fe2bc8/5a00a071-6c5b-4da2-bf78-b21c858ce56e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Release reservations for canceled orders". */
const policy: PolicyRules = #{
  id: "5a00a071-6c5b-4da2-bf78-b21c858ce56e",
  name: "Release reservations for canceled orders",
  language: "e104e90b-3197-4bd4-8606-d1b971fe2bc8",
  languageName: "Inventory",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "2ac81dff-3d62-43f7-b046-7b2780fdb142",
          command: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          commandName: "ReleaseStockReservation",
          description: "When an order is canceled, release each reservation recorded for that order.",
        },
      ],
    },
  ],
};
