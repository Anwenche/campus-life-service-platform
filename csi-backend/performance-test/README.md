# 性能测试目录

## 测试脚本

- `campus-service-phase2.jmx`：第二阶段缓存与聚合接口压测脚本。
- `campus-service-phase3.jmx`：第三阶段真实性能基准脚本。

## Phase 3覆盖接口

- `GET /api/home/dashboard`
- `GET /api/campus-services?pageNum=1&pageSize=10&status=1`
- `POST /api/campus-service-orders/page`
- `GET /api/articles?pageNum=1&pageSize=10`

## 运行步骤

1. 启动 Redis。

```bash
redis-server --daemonize yes
```

2. 启动后端。

```bash
mvn spring-boot:run
```

3. 获取管理员登录 Token。

```bash
TOKEN=$(curl -s -X POST http://localhost:8080/api/auth/login \
  -H 'Content-Type: application/json' \
  -d '{"username":"admin","password":"admin123"}' \
  | python3 -c 'import sys,json; print(json.load(sys.stdin)["token"])')
```

4. 执行 JMeter。

```bash
jmeter -n \
  -t performance-test/campus-service-phase3.jmx \
  -l performance-test/results/campus-service-phase3.jtl \
  -JHOST=localhost \
  -JPORT=8080 \
  -JPROTOCOL=http \
  -JAUTH_TOKEN="Bearer $TOKEN"
```

## 本轮结果文件

- `results/campus-service-phase3.jtl`：JMeter 原始采样结果。
- `results/sql-explain/before_indexes.txt`：应用性能索引前的 EXPLAIN。
- `results/sql-explain/after_indexes.txt`：应用性能索引后的 EXPLAIN。
- `results/sql-explain/traditional_after_indexes.txt`：传统表格格式的 EXPLAIN。

## 注意

本项目开发环境开启了 MyBatis SQL 控制台输出，压测时会影响吞吐量和响应时间。正式压测前建议关闭 SQL stdout 日志。
