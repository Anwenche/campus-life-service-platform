# Database Design

## Database Type

Current target database: MySQL.

Recommended charset:

```sql
utf8mb4
```

## Script Locations

Main scripts are currently stored in:

- `csi-backend/sql/`
- `database/`

## Core Domains

- User and role
- Campus service
- Service order
- Address
- Article and comment
- Notice
- Course and attendance

## ER Diagram Placeholder

Add exported ER diagrams to:

```text
database/er/
```

## Migration Rules

- Migration scripts should be named by date and purpose.
- Scripts should be repeatable when possible.
- Destructive changes must be reviewed before execution.
- Production data changes need backup steps.

## Pending Work

- Add final ER diagram image.
- Add full table dictionary.
- Add index design explanation.
