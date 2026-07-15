# Contributing Guide

感谢参与校园便利服务平台开发。本文档用于统一团队协作方式，保证代码、文档和提交记录都适合课程展示和后续维护。

## Git Flow

- `main`：稳定分支，只合并已验证版本。
- `develop`：日常集成分支。
- `feature/*`：功能开发分支，例如 `feature/service-order`.
- `fix/*`：缺陷修复分支，例如 `fix/login-redirect`.
- `docs/*`：文档更新分支，例如 `docs/deploy-guide`.
- `release/*`：版本发布准备分支。

## 分支规范

```text
feature/<short-name>
fix/<short-name>
docs/<short-name>
chore/<short-name>
release/<version>
```

分支名使用英文小写和短横线，不使用中文、空格或个人昵称。

## Commit 规范

采用 Conventional Commits：

```text
feat: add campus service order list
fix: correct login redirect after register
docs: update deployment guide
style: adjust public home layout
refactor: simplify service publish form schema
test: add attendance validation tests
chore: update repository templates
```

常用类型：

- `feat`：新增功能
- `fix`：修复问题
- `docs`：文档
- `style`：样式或格式，不改变逻辑
- `refactor`：重构，不改变功能
- `test`：测试
- `chore`：工程化或依赖维护

## Pull Request 规范

提交 PR 前请确认：

- 说明本次修改目标。
- 关联对应 Issue。
- 列出主要修改文件。
- 说明测试方式和结果。
- 如果改了页面，补充截图。
- 不包含无关格式化和大文件。
- 不提交真实账号、密码、Token、手机号、定位等敏感信息。

## Issue 规范

Issue 应包含：

- 问题或需求背景
- 复现步骤或预期效果
- 当前结果
- 截图或日志
- 负责人
- 优先级

## Code Review 规范

重点检查：

- 是否影响现有接口和业务流程
- 是否存在越权访问风险
- 是否存在明显性能问题
- 是否缺少空状态、错误状态或加载状态
- 是否提交敏感配置
- 是否有必要更新文档和截图

## 目录规范

- 前端代码：`csi-frontend/`
- 后端代码：`csi-backend/`
- 移动端代码：`MyApplication/`
- 项目文档：`docs/`
- 部署模板：`deploy/`
- 数据库说明：`database/`
- 脚本模板：`scripts/`
- 展示截图：`screenshots/`

## 编码规范

- 前端优先复用组件、API 模块和统一样式变量。
- 后端保持 Controller、Service、Mapper 分层。
- 数据库脚本要可重复执行或说明执行顺序。
- 新增接口必须说明权限范围。
- 不在业务代码中硬编码本地路径、真实密码或服务器地址。
