# Security Policy

## Supported Versions

|Version|Supported|
|-|-|
|main|Yes|
|develop|Best effort|

## Reporting A Vulnerability

Please report security issues privately to the project maintainer or teacher instead of opening a public issue.

Include:

- Affected module
- Reproduction steps
- Potential impact
- Suggested fix if known

## Sensitive Data Rules

Do not commit:

- Database passwords
- Redis passwords
- JWT secrets
- API keys
- Real phone numbers
- Real location data
- Private user data

Use environment variables or local-only configuration files for secrets.
