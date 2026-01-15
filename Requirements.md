SmartStock Lite — Requirements (Milestone 2)

Background
SmartStock Lite is a lean inventory manager for a single store/warehouse. It focuses on products, suppliers, stock movements (IN/OUT/ADJUST), and a low-stock report based on per-product reorder level.
MoSCoW Requirements
Must
- Create/Read/Update/Delete Product (sku, name, category, reorderLevel, optional barcode).
- Create/Read/Update/Delete Supplier (name, email, phone).
- Record StockMovement with fields: product, quantity, movementType (IN|OUT|ADJUST), timestamp, note.
- Maintain current stock per product as the sum of movements (IN − OUT ± ADJUST); prevent OUT that would make stock negative.
- Show Low-Stock Report = products where currentStock ≤ reorderLevel.
- Persist data in **H2** (file or in-memory) so the app restarts with consistent data during demos.
- Provide CLI demo flow to exercise core use cases.
- Include UML: domain model class diagram (`DomainModel.puml` in this branch).

Should
- CSV export of product list and low-stock report.
- Basic validation and friendly error messages in CLI.
- Lightweight unit tests for core service logic (stock in/out, low-stock calc).

Could
- CSV import for products.
- Optional reorder helper command (suggest quantities when below reorderLevel).

Won’t (MVP)
- Multi-warehouse, authentication/roles, pricing/tax rules, dashboards, web GUI.

 Core Use Cases
1. UC-01 Create Product — User enters SKU, name, category, reorderLevel; system confirms save.
2. UC-02 Update Product — User edits product fields; system validates and persists.
3. UC-03 Record Stock IN — User selects product and quantity; system creates IN movement and updates current stock.
4. UC-04 Record Stock OUT — User selects product and quantity; system prevents negative stock; creates OUT movement.
5. UC-05 Adjust Stock — Supervisor records an ADJUST movement (positive or negative) with a note.
6. UC-06 Low-Stock Report — User views products with currentStock ≤ reorderLevel; optional CSV export.
7. UC-07 Manage Supplier — CRUD supplier; link supplier when recording a purchase IN (optional for MVP).

## Non-Functional Requirements
- Runtime: Java 17, console application.
- Build: Maven.
- Reliability: movement operations considered atomic; on failure, no partial update.
- Usability: clear CLI menu and confirmations.
- Portability: runs on Windows/macOS/Linux with JDK 17 only.

 Constraints & Assumptions
- Single store/location; one currency; no taxes/pricing rules in MVP.
- Concurrency: single-user demo; no simultaneous writers.

 Acceptance Criteria (Milestone 2)
- `Requirements.md` exists on branch `2-requirements-and-domain-model`.
- `DomainModel.puml` renders to a class diagram with entities and relationships defined in the next step.
