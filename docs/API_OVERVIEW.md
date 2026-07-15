# API Overview

## Base URL

Development:

```text
http://127.0.0.1:8080/api
```

Production should use Nginx reverse proxy:

```text
/api
```

## Main API Groups

|Domain|Purpose|
|-|-|
|Auth|Login, register, current user|
|Campus Service|Service list, detail, status|
|Orders|Create, accept, process, complete, cancel, review|
|Addresses|Default address, common address, recent address|
|Notices|Notice list and detail|
|Articles|Article list, detail, comments|
|Attendance|Courses, sessions, records, statistics|
|Permissions|Roles and permission checks|

## API Documentation

If OpenAPI or Knife4j is enabled, check the backend local documentation page after startup.

## Placeholder Sections

- Request examples
- Response examples
- Error code list
- Permission matrix per API
