// m1spec-artifact: event 3f38fba9-df90-4e90-a85c-f90a2f9008ec/a56fc404-1b75-4551-a56a-84cf28910d42
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundFailed" of the domain language "Payment". */
const event: EventContract = #{
  id: "a56fc404-1b75-4551-a56a-84cf28910d42",
  name: "RefundFailed",
  language: "3f38fba9-df90-4e90-a85c-f90a2f9008ec",
  languageName: "Payment",
  response: #{
    enabled: true,
    statusCode: 200,
    body: "{\"refund\":{\"refundId\":\"edb9b0b8-8d83-42af-8ba7-4fe768b62be2\",\"paymentId\":\"5bcb70f4-8785-4be8-b38a-f1de18bdb8b4\",\"amount\":100.00,\"currency\":\"USD\",\"status\":\"failed\"}}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.RefundFailed";
  source: string;
  data: EventData;
}

model EventData {
  refund: Refund;
}

/** A requested or recorded repayment of money for a Payment. */
model Refund {
  @format("uuid") refundId: string;
  paymentId: string;
  amount: decimal;
  currency: string;
  status: RefundStatus;
}

enum RefundStatus {
  requested,
  succeeded,
  failed,
}
