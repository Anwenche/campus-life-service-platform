# System Architecture

## Overview

校园便利服务平台采用前后端分离架构：

- Web 前端：Vue3 + Vite
- 后端：Spring Boot REST API
- 数据库：MySQL
- 缓存：Redis
- 移动端：HarmonyOS ArkTS

## Architecture Diagram

```mermaid
flowchart TB
  Browser["Web Browser"] --> Frontend["Vue3 Frontend"]
  Harmony["HarmonyOS App"] --> Backend["Spring Boot Backend"]
  Frontend --> Backend
  Backend --> Auth["JWT / Role Permission"]
  Backend --> Service["Service Layer"]
  Service --> Mapper["MyBatis-Plus Mapper"]
  Mapper --> DB["MySQL"]
  Service --> Cache["Redis / Redisson"]
  Backend --> Monitor["Actuator / Logs"]
```

## Layers

### Frontend Layer

Handles routes, pages, form interactions, role menus, and user feedback.

### Backend API Layer

Exposes REST APIs and performs authentication, validation, and permission checks.

### Service Layer

Contains campus service, order, attendance, article, notice, address, and role logic.

### Data Layer

Uses MyBatis-Plus mappers and SQL scripts.

### Cache Layer

Redis is used for hot data, cache protection, and performance optimization.

## Placeholder Sections

- Detailed sequence diagrams
- Production topology
- Monitoring topology
- HarmonyOS integration flow
