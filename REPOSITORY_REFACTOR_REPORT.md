# Repository Engineering Report

## Goal

本轮只进行 GitHub 仓库工程化整理，不修改业务逻辑、不修改接口、不修改数据库、不移动前后端源码目录。

## 新增文件

- `LICENSE`
- `.github/CODE_OF_CONDUCT.md`
- `.github/SECURITY.md`
- `.github/SUPPORT.md`
- `.github/ISSUE_TEMPLATE/task.md`
- `docs/PROJECT_STRUCTURE.md`
- `docs/SYSTEM_ARCHITECTURE.md`
- `docs/DATABASE_DESIGN.md`
- `docs/API_OVERVIEW.md`
- `docs/ROLE_PERMISSION.md`
- `docs/DEPLOYMENT_GUIDE.md`
- `docs/TEAM_DEVELOPMENT_GUIDE.md`
- `docs/TEST_PLAN.md`
- `docs/GITHUB_REPOSITORY_SETUP.md`
- `deploy/nginx/campus-service.conf`
- `deploy/systemd/campus-backend.service`
- `deploy/docker/Dockerfile.backend`
- `deploy/docker/Dockerfile.frontend`
- `deploy/docker/docker-compose.yml`
- `deploy/shell/deploy-example.sh`
- `scripts/build.sh`
- `scripts/run.sh`
- `scripts/clean.sh`
- `scripts/git-sync.sh`
- `scripts/release.sh`
- `database/README.md`
- `database/sql/README.md`
- `database/er/README.md`
- `database/migrations/README.md`
- `database/init/README.md`
- `screenshots/README.md`

## 修改文件

- `README.md`
- `.gitignore`
- `CONTRIBUTING.md`
- `CHANGELOG.md`
- `.github/ISSUE_TEMPLATE/bug_report.md`
- `.github/ISSUE_TEMPLATE/feature_request.md`
- `.github/PULL_REQUEST_TEMPLATE.md`

## 目录变化

新增或补齐以下目录：

```text
.github/
docs/
deploy/
scripts/
screenshots/
database/
```

保留现有主工程目录：

```text
csi-frontend/
csi-backend/
MyApplication/
```

原因：避免移动目录导致当前本地启动、IDE 配置和老师后续代码接入出问题。

## 推荐提交顺序

1. `docs: add repository engineering documents`
2. `chore: add github issue and pull request templates`
3. `chore: add deployment and script templates`
4. `docs: update readme and changelog`

如果当前工作区还有业务代码改动，建议单独提交，不要和本轮仓库工程化混在一起。

## GitHub 初始化建议

1. 创建 GitHub 仓库。
2. 推送当前代码。
3. 创建 `develop` 分支。
4. 开启 `main` 分支保护。
5. 使用 Issue 分配任务。
6. 每次修改通过 PR 合并。

## 未来团队协作建议

- 每位成员使用自己的 GitHub 账号。
- 不伪造提交历史。
- 每个功能对应 Issue、分支、PR 和测试证据。
- 代码合并前至少一人 Review。
- 展示前补齐截图、演示账号、部署说明和测试记录。

## 注意事项

- 本轮未运行构建，因为没有修改业务代码。
- 本轮未导入数据库，也未修改数据库脚本。
- `.gitignore` 已加入生产配置和敏感文件忽略项；如果某些敏感文件此前已经被 Git 跟踪，需要后续单独从索引中移除。
