// m1spec-artifact: policy 188e5774-97f1-48ee-b34e-2386843ad653/9632c4b8-1e27-46ff-87a2-d7f38d30f5de
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Cancel or refund payment for canceled orders". */
const policy: PolicyRules = #{
  id: "9632c4b8-1e27-46ff-87a2-d7f38d30f5de",
  name: "Cancel or refund payment for canceled orders",
  language: "188e5774-97f1-48ee-b34e-2386843ad653",
  languageName: "Payment",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "b87d6d00-ebb8-4ffa-8d35-ea68e9dd1b75",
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
          id: "dd715e16-0195-4d8d-81f0-0b2ee2a92e87",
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
          id: "d264d7d3-9a08-4ac2-80e7-cd02bbe0e44a",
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
          id: "bd32962a-af8e-4da9-8374-a02e9258624d",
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
