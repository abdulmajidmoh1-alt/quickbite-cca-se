# QuickBite – Ethics Checklist and Mitigation

QuickBite handles personal data, addresses and payments, so privacy and security are its biggest ethical risks. The table lists each issue, its impact and how the team reduces it.

| Area | Ethical issue in QuickBite | Impact if ignored | Mitigation |
| --- | --- | --- | --- |
| Privacy and consent | Collects name, phone, email and delivery address | Misuse or leak of personal data | Collect only fields needed to deliver; a clear privacy notice and consent checkbox at sign-up; users can delete their account |
| Data protection | Order history shows where and when a person eats | Profiling or tracking of users | Row Level Security so each user sees only their own orders; staff see only their restaurant's orders |
| Security | Login, sessions and payment flow could be attacked | Account takeover, fake orders, fraud | Supabase Auth with hashed passwords; HTTPS only; payment signature verified on the server; inputs validated against SQL injection and XSS (OWASP Top 10) |
| Secrets in code | API keys could be pushed to GitHub | Anyone could access the database or payment account | `.env` + `.gitignore`; only the public anon key in the frontend; GitHub secret scanning on |
| Payment safety | Card or UPI details | Financial loss | QuickBite never stores card details; the payment gateway handles them; test mode during the project |
| Fairness and accessibility | Users with poor eyesight, older users or slow internet | Some users excluded | Good contrast, large buttons, alt text, keyboard navigation, light pages that load on slow 4G |
| Fairness to restaurants | Ranking could favour some restaurants | Unfair business advantage | Neutral default order (by distance or name); any “promoted” listing clearly labelled |
| Accuracy and safety | Wrong prices, missing allergen info, wrong order status | Customer overcharged or served unsafe food | Prices calculated on the server; restaurants must fill in veg/non-veg and allergen notes; status changed only by the restaurant |
| Intellectual property | Food images, icons, templates, code libraries | Copyright violation | Use own photos or Creative Commons / Unsplash images with credit; list every open-source library and its licence in the README |
| Transparency and accountability | Users must know limits of the system | False expectations | Show delivery time as an estimate; document limitations, assumptions and known risks in the report; name an owner for each module |

## Professional responsibilities

The team follows the ACM/IEEE Software Engineering Code of Ethics. In practice the team will:

- put users' safety and privacy first, before features or deadlines;
- be honest about what the system can and cannot do, including its limits and test-mode payment;
- do its own work, credit every source, and not copy another team's project;
- review each other's work and report bugs instead of hiding them;
- keep the repository free of passwords, real personal data and confidential information.
