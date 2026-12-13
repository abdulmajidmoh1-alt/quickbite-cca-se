# QuickBite – Process Model: Incremental

The team chose the **Incremental model**. QuickBite is built and delivered in three working increments, and each one adds features on top of the last. This matches how the project actually grew: menu and cart first, then coupons and payment, then tracking and admin.

**Analogy:** building a house floor by floor. The ground floor is usable before the first floor is added.

## 3.1 Increments

| Increment | Features delivered | Requirements covered |
| --- | --- | --- |
| Increment 1 – Core ordering | Login/registration, restaurant and menu browsing, cart, place order (cash on delivery) | FR1, FR2, FR3, FR5 (partly) |
| Increment 2 – Coupons and payment | Coupon validation, online payment in test mode, order history | FR4, FR5, FR7 |
| Increment 3 – Tracking and management | Order status tracking, restaurant dashboard, admin panel, reports | FR6, FR8–FR11 |

Each increment goes through the same mini-cycle: **Analysis → Design → Code → Test → Deliver**.

## 3.3 Justification

| Factor | Why Incremental fits |
| --- | --- |
| Requirements | Core requirements (menu, cart, order) are clear from the start; extras like coupons and tracking can follow later |
| Expected changes | Feedback after each release (e.g. coupon rules, payment flow) is added in the next increment |
| Team | A small student team can finish and test one increment at a time alongside other subjects |
| Risk | A working product exists early; if time runs out, Increment 1–2 is still a usable system |
| Testing | Each increment is tested before the next one starts, so bugs are caught early |

**Why not the others:** Waterfall needs all requirements fixed up front and gives no working product until the end. Spiral is built for large, high-risk projects. Full Scrum needs daily stand-ups and a product owner, which a student team cannot run every day. The team still uses a Trello board in a Scrum-like way to track tasks.


Diagram: `diagrams/01_process_model_incremental.png`
