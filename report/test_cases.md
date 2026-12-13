# QuickBite – Test Cases

Planned test cases for each increment. Fill in **Actual result** and **Status** (Pass / Fail) when the test is run.

| ID | Increment | Feature | Steps | Expected result | Actual result | Status |
|---|---|---|---|---|---|---|
| TC01 | 1 | Registration | Sign up with a new email and password | Account created, user logged in | | |
| TC02 | 1 | Login (wrong password) | Log in with a wrong password | Error shown, user not logged in | | |
| TC03 | 1 | Add to cart | Add 2 × an item from a menu | Cart shows the item with quantity 2 and correct subtotal | | |
| TC04 | 1 | Quantity limit | Set quantity to 21 | Rejected; maximum is 20 | | |
| TC05 | 1 | Place COD order | Checkout with cash on delivery | Order saved with status *placed*; cart emptied | | |
| TC06 | 2 | Valid coupon | Apply an active coupon above its minimum order | Discount applied to the total | | |
| TC07 | 2 | Invalid / expired coupon | Apply an expired code | Error shown; order continues at full price (flow A1) | | |
| TC08 | 2 | Online payment success | Pay with a Razorpay test card | Payment *success*; order *placed*; confirmation shown | | |
| TC09 | 2 | Online payment failure | Use a test card that fails, or close the window | Payment *failed*; order stays *pending_payment*; cart kept (flow A2) | | |
| TC10 | 2 | Double click on Pay | Click Pay twice quickly | Only one order is created (NFR3, flow A4) | | |
| TC11 | 3 | Status update | Restaurant moves an order to *preparing* | Customer sees the new status without refreshing | | |
| TC12 | 3 | Restaurant rejects | Restaurant rejects a paid order | Order *cancelled*; payment *refunded*; customer notified (flow A3) | | |
| TC13 | 3 | Access control | Customer A opens customer B's order URL | Access denied (Row Level Security) | | |
