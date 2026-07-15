# Test Plan

## Scope

This document defines the planned test coverage for course demonstration and repository review.

## Core Flows

- Register and login
- Browse services
- Publish service request
- Select address
- Create order
- Accept order
- Complete order
- Review order
- Browse notices
- Browse articles
- Join course
- Teacher starts attendance
- Student completes attendance
- Role-based access control

## Frontend Checks

- Page rendering
- Form validation
- Loading state
- Empty state
- Error state
- Route refresh
- Responsive layout

## Backend Checks

- API success responses
- Validation failures
- Permission failures
- Duplicate submission prevention
- Redis fallback
- Database query correctness

## Build Checks

```bash
cd csi-frontend && npm run build
cd csi-backend && mvn test
```

## Pending Work

- Add automated frontend tests.
- Add integration test environment.
- Add final demo checklist.
