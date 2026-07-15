# JVM 运行分析报告

## 当前 JVM 环境

```text
OpenJDK 17.0.19 Temurin
OpenJDK 64-Bit Server VM
```

本轮没有修改 JVM 启动参数。后端使用 Spring Boot Maven 插件直接启动：

```bash
mvn spring-boot:run -Dspring-boot.run.profiles=perf
```

## 运行观察

Phase5 10 分钟稳定性测试前后 JVM 指标如下：

| 指标 | 压测前 | 压测后 |
|---|---:|---:|
| JVM used memory | 166.55 MB | 247.90 MB |
| live threads | - | 88 |
| GC pause count | - | 42 |
| GC pause total time | - | 0.166s |

## 分析

- 压测期间 JVM 内存从约 166.55MB 上升到约 247.90MB，属于 Spring Boot 本地压测的正常波动。
- GC 总暂停时间 0.166 秒，没有表现出明显 GC 压力。
- 首页线程池压测后队列长度为 0，没有出现任务堆积。
- Hikari 连接池 active 和 pending 均为 0，压测结束后没有数据库连接等待。

## 优化建议

当前阶段不建议随意修改 JVM 参数，原因：

- 本地压测没有出现明显 GC 或内存瓶颈。
- 项目还处于课程项目开发阶段，固定 JVM 参数反而可能降低不同电脑上的兼容性。

如果以后要部署到服务器，可以再考虑：

```text
-Xms512m
-Xmx512m
-XX:+UseG1GC
```

是否使用这些参数，需要结合服务器内存、并发目标和真实压测结果决定。
