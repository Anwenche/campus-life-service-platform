# Team Development Guide

## Workflow

1. Create or pick an Issue.
2. Create a branch from `develop`.
3. Implement the task.
4. Run local checks.
5. Open a Pull Request.
6. Ask at least one teammate to review.
7. Merge after approval.

## Branch Examples

```bash
git checkout develop
git pull
git checkout -b feature/service-order
```

## Commit Examples

```bash
git commit -m "feat: add service order detail page"
git commit -m "fix: prevent student from viewing others attendance"
git commit -m "docs: update deployment guide"
```

## Review Checklist

- Does the change match the requirement?
- Does it affect existing business logic?
- Are permissions checked by backend?
- Are errors shown clearly?
- Are docs updated?

## Team Evidence

Use `docs/TEAMWORK_EVIDENCE.md` to record:

|Member|Module|Issue|Branch|PR|Commit|Evidence|
|-|-|-|-|-|-|-|
|TBD|TBD|TBD|TBD|TBD|TBD|TBD|
