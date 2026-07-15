# Phase5 稳定性测试报告

## 测试目标

验证首页聚合接口在 100 并发、10 分钟持续访问下是否稳定，重点观察：

- 平均响应时间
- P95 响应时间
- TPS
- 错误率
- JVM 内存变化
- 首页异步线程池队列情况

## 测试环境

- 操作系统：macOS arm64
- Java：OpenJDK 17.0.19 Temurin
- Spring Boot：3.3.1
- MyBatis Plus：3.5.7
- Redis：本机 Redis，Redisson 3.32.0
- MySQL：本机 MySQL，库名 `csi_employee`
- JMeter：本机 JMeter

## 测试脚本

脚本文件：

```text
performance-test/campus-service-phase5-stability.jmx
```

执行命令：

```bash
jmeter -n \
  -t performance-test/campus-service-phase5-stability.jmx \
  -l performance-test/results/campus-service-phase5-stability.jtl \
  -j performance-test/results/campus-service-phase5-stability-jmeter.log \
  -JHOST=localhost \
  -JPORT=8080 \
  -JDURATION_SECONDS=600 \
  -JTARGET_THROUGHPUT_PER_MIN=6000
```

## 测试接口

| 接口 | 方法 | 说明 |
|---|---|---|
| `/api/home/dashboard` | GET | 首页聚合接口 |

## 测试配置

| 配置项 | 值 |
|---|---:|
| 并发用户 | 100 |
| 持续时间 | 600 秒 |
| 目标吞吐 | 6000 次/分钟 |

## 测试结果

| 接口 | 并发 | 样本数 | 平均响应(ms) | P90(ms) | P95(ms) | 最大响应(ms) | TPS | 错误率 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/api/home/dashboard` | 100 | 60085 | 1.44 | 2 | 3 | 91 | 100.15 | 0% |

## JVM 和线程池观察

| 指标 | 压测前 | 压测后 |
|---|---:|---:|
| JVM used memory | 166.55 MB | 247.90 MB |
| 首页线程池 activeCount | 0 | 0 |
| 首页线程池 queueSize | 0 | 0 |
| 首页线程池 completedTaskCount | 4 | 240344 |
| Hikari active connections | - | 0 |
| Hikari pending connections | - | 0 |

GC 指标：

- GC pause count：42
- GC pause total time：0.166s
- live threads：88

## 结论

本轮 10 分钟稳定性测试中，首页接口没有出现错误，P95 为 3ms，线程池队列没有堆积，数据库连接池也没有等待连接的情况。Phase5 的分布式锁、异步降级和限流保护没有破坏现有接口可用性。

## 后续建议

- 增加 `/api/campus-services` 带 token 的稳定性压测。
- 增加限流触发测试，专门验证 HTTP 429 响应。
- 如果后续部署多实例，需要在真实多实例环境下再次验证 Redisson 锁效果。
