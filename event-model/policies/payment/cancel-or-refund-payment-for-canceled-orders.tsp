// m1spec-artifact: policy 8bb762d2-fa06-40c4-aea2-adc926b8f81e/9632c4b8-1e27-46ff-87a2-d7f38d30f5de
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Cancel or refund payment for canceled orders". */
const policy: PolicyRules = #{
  id: "9632c4b8-1e27-46ff-87a2-d7f38d30f5de",
  name: "Cancel or refund payment for canceled orders",
  language: "8bb762d2-fa06-40c4-aea2-adc926b8f81e",
  languageName: "Payment",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "a50d457c-29ef-4d68-bf4f-679c051d78bb",
          condition: #{
            field: "EventEnvelope.data.paymentStatus",
            operator: "eq",
            value: "pending",
          },
          command: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          commandName: "CancelPayment",
          description: "When the canceled order's payment is pending, cancel the payment.",
        },
        #{
          id: "5daf943f-913a-4937-88ae-48a2cbd6b250",
          condition: #{
            field: "EventEnvelope.data.paymentStatus",
            operator: "eq",
            value: "authorized",
          },
          command: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          commandName: "CancelPayment",
          description: "When the canceled order's payment is authorized, cancel the payment.",
        },
        #{
          id: "e85b7d7e-29a6-4ae3-8d56-5af6ae3e7039",
          condition: #{
            field: "EventEnvelope.data.paymentStatus",
            operator: "eq",
            value: "captured",
          },
          command: "14acfab0-aa76-431f-a754-c276b43cd742",
          commandName: "RefundPayment",
          description: "When the canceled order's payment is captured, request a refund.",
        },
        #{
          id: "1c2d8fd3-51e0-414e-89e8-f51ce4da4afc",
          condition: #{
            field: "EventEnvelope.data.paymentStatus",
            operator: "eq",
            value: "partially_refunded",
          },
          command: "14acfab0-aa76-431f-a754-c276b43cd742",
          commandName: "RefundPayment",
          description: "When the canceled order's payment is partially refunded, request a refund for the remaining captured amount.",
        },
      ],
    },
  ],
};
