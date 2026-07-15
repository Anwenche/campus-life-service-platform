# GitHub Repository Setup

## Initialize Remote Repository

```bash
git remote add origin git@github.com:<org-or-user>/<repo>.git
git push -u origin main
```

## Recommended Branches

- `main`
- `develop`

## Recommended Protection Rules

- Require pull request before merging into `main`.
- Require at least one approval.
- Require status checks when CI is added.
- Prevent force pushes to `main`.

## First Issues

Create Issues for:

- Frontend polish
- Backend validation
- Database scripts cleanup
- HarmonyOS demo flow
- Deployment verification

## Release Checklist

- README updated
- CHANGELOG updated
- Screenshots added
- Build passed
- Demo accounts documented
- Deployment guide checked
