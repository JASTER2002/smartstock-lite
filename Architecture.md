# SmartStock Lite — Architecture (Milestone 3)

## Overview
A small **console** app with a clean, layered design and an H2 database. The goal is to keep domain + services independent so we can add a GUI/REST later without changing business code.

## Layers & Packages
- **cli/** — console menu & commands (I/O only)
- **service/** — business rules (stock in/out, validations, low-stock)
- **repository/** — data access (Product, Supplier, StockMovement, Order, OrderItem)
- **domain/** — entities (POJOs) & enums
- **util/** — helpers (DB bootstrap, CSV export)



## Key Flows
1. **Record Stock IN**: CLI → `InventoryService.recordIn(productId, qty, supplierId)`  
   - validate `qty>0` → write `StockMovement(IN)` → recompute stock → emit `StockChanged`
2. **Record Stock OUT**: CLI → `InventoryService.recordOut(productId, qty)`  
   - prevent negative stock → write `StockMovement(OUT)` → emit `StockChanged`
3. **Low-Stock Report**: CLI → `ReportService.lowStock()` → query stock view → list products `currentStock ≤ reorderLevel`

## Design Patterns Mapped
- **Strategy** — Pricing/Reorder strategies pluggable in services
- **Factory Method** — `StrategyFactory` selects concrete strategies from config/enum
- **Builder** — `OrderBuilder` constructs complex orders safely
- **Observer** — publish `OrderPlaced` / `StockChanged` for side effects (log/notify/report)

## Component Diagram (PlantUML)
```plantuml
@startuml
skinparam componentStyle rectangle
[CLI] --> [Service]
[Service] --> [Repository]
[Repository] --> [H2 Database]
[Service] ..> (Observer) : publish events
(Observer) ..> [Logger]
@enduml


