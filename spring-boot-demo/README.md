# Spring Boot 3 入门示例

这是第 13 章 Spring Boot 3 入门示例，可以在 IDEA 里单独作为 Maven 项目运行。

## 必须会

1. 打开 `pom.xml`，看 `spring-boot-starter-parent` 和 `spring-boot-starter-web`。
2. 打开 `src/main/java/com/lansq/boot/BootApplication.java`，看 `@SpringBootApplication` 和 `main` 方法。
3. 打开 `src/main/java/com/lansq/boot/controller/HelloController.java`，看 `@RestController`、`@GetMapping`。
4. 打开 `src/main/resources/application.yml`，看内置 Tomcat 端口配置。
5. 运行 `BootApplication`，访问 `http://localhost:8080/hi?name=zhangsan`。
6. 访问 `http://localhost:8080/list`，看 Spring Boot 自动把对象列表转成 JSON。

## Spring Boot 整合 MyBatis-Plus 必须会

1. 打开 `pom.xml`，看 `mybatis-plus-spring-boot3-starter` 和 `mysql-connector-j`。
2. 打开 `BootApplication.java`，看 `@MapperScan("com.lansq.boot.mapper")`。
3. 打开 `src/main/java/com/lansq/boot/entity/Dept.java`，看 `@TableName("dept2")` 和 `@TableId(type = IdType.AUTO)`。
4. 打开 `src/main/java/com/lansq/boot/mapper/DeptMapper.java`，看 `BaseMapper<Dept>`。
5. 打开 `src/main/java/com/lansq/boot/service/DeptService.java` 和 `impl/DeptServiceImpl.java`，看 `IService`、`ServiceImpl`。
6. 打开 `src/main/java/com/lansq/boot/controller/DeptController.java`，看 `/dept` 如何调用 `deptService.list()`。
7. 先执行 `sql/dept.sql`，再运行 `BootApplication`，访问 `http://localhost:8080/dept`。

## 实体对象注解映射细节

1. 类名 `Dept` 默认会找 `dept` 表；加 `@TableName("dept2")` 后，就改成查 `dept2` 表。
2. 主键字段不是普通的 `id`，所以用 `@TableId(type = IdType.AUTO)` 告诉 MyBatis-Plus 这是自增主键。
3. `deptId`、`deptName`、`deptLoc` 默认会自动对应 `dept_id`、`dept_name`、`dept_loc`。
4. 如果字段名完全对不上，可以用 `@TableField("数据库列名")` 单独指定。

## 验证

```bash
mvn test package
mvn spring-boot:run
```

数据库测试 `DeptServiceTest` 默认禁用，因为它需要本机 MySQL 和 `dept2` 表。准备好数据库后，可以在 IDEA 里单独运行这个测试类。
