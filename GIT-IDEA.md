# IDEA Git 课堂操作笔记

## 这章学什么

1. Git 是代码版本管理工具。
2. IDEA 可以调用 Git，所以可以在 IDEA 里提交代码。
3. `.gitignore` 用来排除不用提交的文件。
4. `commit` 是保存一个版本快照。
5. `log` 是查看历史提交记录。

## 本机情况

```bash
git --version
git config --get user.name
git config --get user.email
```

当前电脑已经安装 Git，并且已经配置用户名和邮箱。

## 命令行对应 IDEA 操作

```bash
git status
```

对应 IDEA 里看 Git 变更窗口。

```bash
git add .
```

对应 IDEA Commit 窗口里勾选要提交的文件。

```bash
git commit -m "Initial project examples"
```

对应 IDEA 里填写提交说明，然后点 Commit。

```bash
git log --oneline
```

对应 IDEA 底部 Git 面板里的 Log。

## 不要提交什么

1. `target/`：Maven 编译出来的文件。
2. `.idea/`：本机 IDEA 配置。
3. `.DS_Store`：Mac 系统文件。
4. `*.log`：运行日志。
