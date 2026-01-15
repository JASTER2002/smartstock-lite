SmartStock Lite — Milestone 1 (Project Overview & Design Patterns)
Branch: 1-project-and-team
Repo: public, with milestone branches named <n>-<short-name>
Team
•	Solo project — all roles (domain & demo, services & tests, CLI & persistence, docs & UML)
Project Theme (Lean)
SmartStock Lite is a lightweight inventory manager for a single store/warehouse. It tracks products, suppliers, and stock movements (IN/OUT/ADJUST) and highlights low stock items via a simple reorder point. The design is pattern driven and intentionally minimal so later milestones can evolve it to a GUI, REST API, or event driven style without rewriting core logic.
Core Features (MVP)
•	Product & Supplier CRUD (SKU, name, category, reorder level)
•	Stock Movements: receive (IN), issue/sell (OUT), adjust
•	Current Stock computed from movements
•	Low Stock Report (below reorder level)
Out of scope for M1: authentication/roles, multi warehouse, pricing/tax rules, dashboards.
Design Patterns (≥4) & Justification
1.	Strategy — pricing/discount or reorder calculation variants
•	Problem: rules change (no discount, % off, bulk). Big if/else becomes rigid.
•	Solution: PricingStrategy / ReorderStrategy interface with swappable implementations.
•	Why better: Open/Closed; easy unit testing; runtime swapping.
2.	Factory Method — choosing strategies from user/config
•	Problem: client code shouldn’t new concrete strategies.
•	Solution: StrategyFactory builds Cash/Card/... PaymentStrategy or SimpleReorder.
•	Why better: centralized creation; reduced coupling; simple extensions.
3.	Builder — safe construction of complex Order
•	Problem: telescoping constructors & optional fields are error prone.
•	Solution: OrderBuilder.withItems(..).withCustomer(..).withDiscount(..).build().
•	Why better: readability, validation in one place, immutable result.
4.	Observer — decouple side effects after an order/movement
•	Problem: services calling log/report/notify directly creates tight coupling.
•	Solution: publish OrderPlaced / StockChanged events to subscribers.
•	Why better: loose coupling; easy to add notifications/reporting later; path to event driven design.
Pattern → Feature Map
•	Strategy → discount rules & reorder level calc
•	Factory Method → select PaymentStrategy / ReorderStrategy
•	Builder → assemble Order with items/discounts safely
•	Observer → update stock, log, notify after operations
Technology (for later milestones; kept lean now)
•	Language: Java 17
•	Build: Maven
•	DB: H2 (file or in memory) for demos
•	App type: Console (CLI) first; GUI/REST can come later
Submission Checklist (M1)
•	Public repo created
•	Branch 1-project-and-team contains this README.md
•	Each team member can explain one selected pattern (problem → solution → why better)
Notes for Next Milestones
•	M2: requirements & domain model (UML).
•	M3: architecture & database schema.
•	M4+: implementation (repositories/services), reports, tests, CLI.

