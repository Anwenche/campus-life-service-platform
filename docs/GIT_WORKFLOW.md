# Git工作流

## 分支模型

```text
main
└── develop
    ├── feature/12-campus-order-flow
    ├── feature/18-attendance-location
    ├── fix/21-login-redirect
    └── docs/30-deployment-guide
```

## 推荐流程

1. 从老师需求或项目缺口创建 Issue。
2. Issue 分配给真实负责人。
3. 负责人从 `develop` 创建分支。
4. 完成代码和自测后提交 PR。
5. 其他成员 Review。
6. 通过后合并到 `develop`。
7. 阶段版本从 `develop` 合并到 `main`。

## Commit规范

|类型|含义|示例|
|-|-|-|
|feat|新功能|`feat: add address selector for service order`|
|fix|修复问题|`fix: keep teacher orders scoped to current user`|
|docs|文档|`docs: add Linux deployment checklist`|
|test|测试|`test: cover attendance out-of-range case`|
|refactor|重构|`refactor: split service form schema`|
|perf|性能|`perf: cache dashboard statistics`|

## 展示时怎么讲

- 打开 GitHub Issues，说明任务如何拆分。
- 打开 Pull Requests，说明谁负责了哪个模块。
- 打开 Commit 记录，说明每次提交对应的真实工作。
- 打开 Actions 或本地测试截图，说明每次合并前做过验证。

## 禁止行为

- 不修改作者信息冒充其他成员。
- 不一次性生成大量假提交。
- 不把没有测试过的内容写成“已测试通过”。
