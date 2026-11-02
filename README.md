# Car Rental Database Project

A team mini-project for designing and implementing a database for a network of car-rental agencies. The system manages agencies and their cities, vehicles, clients, rentals, payments, and vehicle maintenance.

## Project phases

- **Phase 0 — Design:** UML class or ER diagram, relational schema, primary and foreign keys, a 3NF explanation, named declarative constraints, and test data.
- **Phase 1 — Relational database:** Oracle SQL queries, views, PL/SQL operations, and triggers for rules that cannot be enforced with `CHECK` constraints.
- **Phase 2 — Object-relational database:** Oracle object types and tables, including inheritance, collections, references, and methods.
- **Phase 3 — Document database:** MongoDB document model, data, queries, and aggregation pipelines.
- **Phase 4 — Distributed database:** Distribution design across agency sites and a final comparison of the database approaches.

## Phase 0 core tables

The main business tables are `Agency`, `Vehicle`, `Client`, `Rental`, `Payment`, and `Maintenance`. `Rental` is the central table because each rental links a client, a vehicle, and pickup and return agencies. Supporting tables include `City`, phone tables, and the vehicle and client subtype tables.

The Phase 0 test data should include at least 10 rows in each main table and at least 30 rows in `Rental`. Include supporting rows as needed to satisfy foreign keys and make the later phase queries meaningful.

## Repository contents

Add the project materials here as they are finalized. Suggested organization:

```text
.
├── README.md
├── phase-0/
│   ├── CarRental_Phase0.mdj
│   ├── Phase_0_Relational_schema.docx
│   ├── create_tables.sql
│   └── insert_test_data.sql
├── phase-1/
├── phase-2/
├── phase-3/
└── phase-4/
```

## Team workflow

1. Keep the shared, reviewed version on the `main` branch.
2. Before making a change, pull the latest repository version.
3. Make related edits on a branch with a descriptive name, such as `phase-0-schema` or `phase-1-triggers`.
4. Commit changes with a short message describing what changed.
5. Open a pull request so a teammate can review the change before it is merged into `main`.
6. Keep the diagram, written schema, SQL table definitions, and test data consistent when changing table or column names.

For a small group, agree on final table and column names before splitting the work. Do not commit database passwords, personal credentials, or local connection configuration.

## Database tools

The project brief specifies Oracle Database for Phases 0–2 and MongoDB for Phases 3–4. Use the versions and access method agreed upon by the course team.
