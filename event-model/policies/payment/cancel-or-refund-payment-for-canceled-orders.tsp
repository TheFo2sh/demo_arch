// m1spec-artifact: policy 8b3606a6-779d-44ba-8bb6-853907d5ad14/9632c4b8-1e27-46ff-87a2-d7f38d30f5de
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Cancel or refund payment for canceled orders". */
const policy: PolicyRules = #{
  id: "9632c4b8-1e27-46ff-87a2-d7f38d30f5de",
  name: "Cancel or refund payment for canceled orders",
  language: "8b3606a6-779d-44ba-8bb6-853907d5ad14",
  languageName: "Payment",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "10416026-b9cc-40e0-a514-cd9ff34adcf6",
          condition: #{
            field: "payment.status",
            operator: "eq",
            value: "pending",
          },
          command: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          commandName: "CancelPayment",
        },
        #{
          id: "537687f5-3a22-4a9a-b8fe-98389627381f",
          condition: #{
            field: "payment.status",
            operator: "eq",
            value: "authorized",
          },
          command: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          commandName: "CancelPayment",
        },
        #{
          id: "137228ed-217b-4f79-995f-9715d6f9dbbe",
          condition: #{
            field: "payment.status",
            operator: "eq",
            value: "captured",
          },
          command: "14acfab0-aa76-431f-a754-c276b43cd742",
          commandName: "RefundPayment",
        },
      ],
    },
  ],
};
