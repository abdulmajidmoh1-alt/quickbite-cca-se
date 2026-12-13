# QuickBite – Data Dictionary

Notation: `=` is composed of, `+` and, `[a | b]` one of, `{ }` repeated, `( )` optional, `* *` comment.

**Data flows**

| Name | Type | Definition |
| --- | --- | --- |
| login details | Data flow | email + password |
| order request | Data flow | customer\_id + restaurant\_id + {item\_id + quantity} |
| coupon code | Data flow | code *4–15 uppercase letters/digits* |
| payment details | Data flow | payment\_method \[online \| COD\] + (gateway token) |
| payment request | Data flow | order\_ref + amount + currency + customer\_email |
| payment response | Data flow | gateway\_payment\_id + status \[success \| failed\] + signature |
| order confirmation | Data flow | order\_id + order\_total + estimated\_time + status |
| new order details | Data flow | order\_id + {item\_name + quantity} + delivery\_address + (notes) |
| order status update | Data flow | order\_id + new\_status |
| sales reports | Data flow | date\_range + total\_orders + total\_revenue + {restaurant\_id + revenue} |

**Data stores**

| Store | Contents (key fields) |
| --- | --- |
| D1 Users | user\_id (PK) + name + email + phone + role \[customer \| restaurant \| admin\] + created\_at |
| D2 Restaurants | restaurant\_id (PK) + name + address + owner\_id (FK → Users) + is\_open |
| D3 Menu Items | item\_id (PK) + restaurant\_id (FK) + name + price + category + is\_available + (image\_url) |
| D4 Cart | table cart\_items: user\_id (FK) + item\_id (FK) + quantity; primary key (user\_id, item\_id) |
| D5 Coupons | coupon\_id (PK) + code (unique) + discount\_type \[percent \| flat\] + value + min\_order + expiry\_date + is\_active |
| D6 Orders | order\_id (PK) + user\_id (FK) + restaurant\_id (FK) + (coupon\_id) + subtotal + discount + total + status + delivery\_address + created\_at |
| D7 Payments | payment\_id (PK) + order\_id (FK) + gateway\_payment\_id + amount + method + status + paid\_at |

**Key data elements**

| Element | Type | Rule |
| --- | --- | --- |
| email | VARCHAR(100) | Valid email format, unique |
| price, total | NUMERIC(8,2) | ≥ 0, in Indian rupees (₹) |
| quantity | INTEGER | 1 to 20 per item |
| status (order) | ENUM | pending\_payment, placed, accepted, preparing, out\_for\_delivery, delivered, cancelled |
| status (payment) | ENUM | created, success, failed, refunded |

Field names match `database/schema.sql`.
