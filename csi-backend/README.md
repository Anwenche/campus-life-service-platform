# CSI Backend 登录接口示例

这是第 16 章 Spring Boot 3 数据库登录和 Apipost 示例项目，可以在 IDEA 里单独作为 Maven 项目运行。

## 必须会

1. 先执行 `sql/csi_employee.sql`，创建 `csi_employee` 数据库和 `employee` 表。
2. 打开 `src/main/resources/application.yaml`，看数据库连接、端口 `9000`、MyBatis-Plus SQL 日志配置。
3. 打开 `src/main/java/com/example/csi/CsiApplication.java`，看 `@SpringBootApplication` 和 `@MapperScan`。
4. 打开 `src/main/java/com/example/csi/entity/Employee.java`，看员工实体和 `@TableId`。
5. 打开 `src/main/java/com/example/csi/mapper/EmployeeMapper.java`，看 `@Select` 如何按用户名和密码查员工。
6. 打开 `src/main/java/com/example/csi/service/impl/EmployeeServiceImpl.java`，看登录成功后如何组装 `LoginResponse`。
7. 打开 `src/main/java/com/example/csi/controller/AuthController.java`，看 `/login1` 和 `/login` 两个接口。

## Apipost 测试

GET 测试：

```text
http://localhost:9000/login1?username=admin&password=admin123
```

POST 测试：

```text
http://localhost:9000/login
```

Body 选择 `x-www-form-urlencoded`，填：

```text
username=admin
password=admin123
```

成功会返回 `登录成功`，密码错误会返回 `登录失败`。
