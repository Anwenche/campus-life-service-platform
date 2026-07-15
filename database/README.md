# Database

This directory is the database documentation and organization entry point.

The current runnable SQL scripts remain in `csi-backend/sql/` to avoid breaking existing teacher-provided paths.

## Structure

```text
database/
├── sql/          # SQL index and future consolidated scripts
├── er/           # ER diagrams
├── migrations/   # Migration script notes
└── init/         # Initialization data notes
```

## Main SQL Source

See:

```text
csi-backend/sql/
```

## Recommended Import Order

1. Base schema
2. Permission extension
3. Campus service extension
4. Address and service publish upgrade
5. Attendance migration
6. Demo data
7. Content replacement

Always backup the database before importing scripts in a shared environment.
