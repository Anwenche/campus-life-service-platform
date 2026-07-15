# 第二阶段性能测试报告

## 1. 测试环境

|项目|内容|
|-|-|
|CPU|Apple M2 Pro|
|Memory|16 GB|
|Java版本|OpenJDK 17.0.19|
|Spring Boot版本|3.3.1|
|数据库|MySQL，当前本机客户端版本 9.6.0|
|测试工具|Apache JMeter 5.6+|
|测试计划|`performance-test/campus-service-phase2.jmx`|

说明：本机当前未安装 `jmeter` 命令，因此本轮先建立可执行的测试计划和指标口径，真实压测数据需要安装 JMeter 并配置登录 Token 后补充。

## 2. 测试接口

|接口|方法|说明|
|-|-|-|
|`/api/campus-services?pageNum=1&pageSize=10&status=1`|GET|服务列表接口|
|`/api/home/dashboard`|GET|首页聚合接口|
|`/api/campus-service-orders/page`|POST|订单查询接口|

## 3. 测试参数

|参数|值|
|-|-|
|并发用户|100|
|Ramp-up|10秒|
|持续时间|60秒|
|记录指标|平均响应时间、最大响应时间、P95、吞吐量、错误率|

## 4. 测试结果表

|接口|并发|平均响应|P95|吞吐量|错误率|
|-|-|-|-|-|-|
|服务列表接口|100|待执行|待执行|待执行|待执行|
|首页聚合接口|100|待执行|待执行|待执行|待执行|
|订单查询接口|100|待执行|待执行|待执行|待执行|

## 5. 优化收益分析

- Redis 命中后，服务统计不再重复查询订单表和评价表。
- 空值缓存可以拦截不存在服务 ID 的重复请求，降低缓存穿透对数据库的影响。
- 本地同步锁可以减少热点缓存过期瞬间的重复数据库查询。
- 首页聚合接口把热门服务、统计、通知、分类合并为一次 HTTP 请求，降低前端请求数量和后端接口调度成本。
- 缓存删除策略保证订单、评价、服务、通知变更后不会长期返回旧数据。

## 6. 运行命令

```bash
jmeter -n \
  -t performance-test/campus-service-phase2.jmx \
  -l performance-test/results/campus-service-phase2.jtl \
  -JHOST=localhost \
  -JPORT=8080 \
  -JPROTOCOL=http \
  -JAUTH_TOKEN="Bearer 替换成真实登录token"
```

## 7. 本轮已完成验证

- `mvn -q -DskipTests compile`：通过。
- `mvn -q test`：通过。
- JMeter 压测：未执行，原因是当前机器未安装 `jmeter`，且订单接口需要有效登录 Token。
