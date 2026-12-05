// m1spec-artifact: policy 7d1d580d-ad87-4600-a420-422f5ba91f4b/5a00a071-6c5b-4da2-bf78-b21c858ce56e
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Release reservations for canceled orders". */
const policy: PolicyRules = #{
  id: "5a00a071-6c5b-4da2-bf78-b21c858ce56e",
  name: "Release reservations for canceled orders",
  language: "7d1d580d-ad87-4600-a420-422f5ba91f4b",
  languageName: "Inventory",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "ab73b2c0-2b79-40cd-b1c3-1079377b2f70",
          command: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          commandName: "ReleaseStockReservation",
          description: "When an order is canceled, release each reservation recorded for that order.",
        },
      ],
    },
  ],
};
