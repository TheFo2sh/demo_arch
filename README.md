# demo_architecture

This repository describes the demo domain through its domain languages and architecture. M1Spec maintains the repository; changes made here by hand are overwritten.

## Domain languages

- **Default test Language** covers products, orders, invoices, payments and inventory, with 0 commands and 7 events.
- **Fulfillment** covers preparing, shipping, and delivering items from customer orders, with 5 commands and 4 events.
- **Inventory** covers tracking stock by product variant and location, including reservations, with 6 commands and 5 events.
- **Order** covers recording and managing customer commitments to purchase goods, with 4 commands and 3 events.
- **Payment** covers authorizing, capturing, and refunding customer payments, with 12 commands and 14 events.

## Domain stories

- **Cancel an order** in the Order domain language.

## Systems and their APIs

- **OrderManagementService** — [main.tsp](api-contracts/systems/ordermanagementservice/main.tsp)
  - `POST /orders/{orderId}/cancel` — "CancelOrder"
  - `GET /orders` — "ViewCustomerOrders"
- **FulfillmentService**
- **InventoryService**
- **PaymentService** — [main.tsp](api-contracts/systems/paymentservice/main.tsp)
  - `POST /payments/{paymentId}/cancel` — "CancelPayment"
  - `POST /payments/{paymentId}/refund` — "RefundPayment"
  - `GET /payments/{paymentId}/status` — "ViewPaymentStatus"
  - `POST /refunds/{refundId}/record-result` — "RecordRefund"
- **PaymentProvider** — [main.tsp](api-contracts/systems/paymentprovider/main.tsp)
  - `POST /charges/{chargeId}/void` — "VoidAuthorization"
  - `POST /charges/{chargeId}/refund` — "RefundCharge"

## Repository layout

- `domain-languages/` — domain languages and their work-object models.
- `domain-stories/` — domain stories and their event models.
- `event-model/` — policies and system columns for event models.
- `api-contracts/` — command and event contracts.
- `m1spec/` — M1Spec's schema and decorators for the repository artifacts.
- `c4/` — the C4 architecture specification and model.
