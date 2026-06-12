# MyBatis 与 Spring 课堂示例

这是一个可以直接用 IntelliJ IDEA 打开的 Maven 项目，演示 MyBatis 动态 SQL、多对一映射，以及 Spring 控制反转和依赖注入。

## IDEA 使用

1. 用 IDEA 打开当前文件夹。
2. 等 Maven 自动导入依赖。
3. 如果要连接 MySQL，先执行 `sql/emp.sql`，再按本机数据库修改 `src/main/resources/db.properties`。
4. 运行 `src/test/java/com/lansq/mybatis/EmpMapperTest.java` 可以验证 MyBatis 配置，不需要启动 MySQL。
5. 运行 `src/test/java/com/lansq/spring/SpringDemoTest.java` 可以验证 Spring IoC/DI 配置。

## 查询位置

- XML 嵌套结果多对一示例：`getEmps`
- 注解嵌套结果多对一示例：`getEmps2`
- XML 嵌套查询多对一示例：`getEmps3`
- 注解嵌套查询多对一示例：`getEmps4`
- `<if>` 示例：`src/main/resources/com/lansq/mybatis/EmpMapper.xml` 的 `queryByMinSalary`、`queryBySalaryRange`
- `<where>` 示例：`src/main/resources/com/lansq/mybatis/EmpMapper.xml` 的 `queryByDept`、`queryByWhere`
- `<set>` 部分字段 update 示例：`updateSelective`
- `<foreach>` 批量删除示例：`deleteByIds`
- `<foreach>` 批量插入示例：`insertBatch`
- `<sql>` 和 `<include>` 公共 SQL 示例：`EmpColumns`

## Spring 位置

- 注解版 IoC 示例：`src/main/java/com/lansq/spring/ioc/IocDemo.java`
- 注解版 DI 示例：`src/main/java/com/lansq/spring/di/DiDemo.java`
- XML 版 IoC 示例：`src/main/java/com/lansq/spring/xml/XmlIocDemo.java`
- XML 版 DI 示例：`src/main/java/com/lansq/spring/xml/XmlDiDemo.java`
- XML 配置文件：`src/main/resources/spring-beans.xml`

## IDEA 必须会

1. 打开 `EmpMapper.java`，看接口方法名。
2. 打开 `EmpMapper.xml`，看同名 SQL 标签。
3. 运行 `EmpMapperTest`，确认每个动态 SQL 标签生成的最终 SQL。
4. 运行 `DynamicSqlDemo`，在控制台查看 SQL 输出。

## Spring Test 和 Log4j2 必须会

1. 打开 `pom.xml`，看 `spring-test`、`junit-jupiter`、`log4j-core`、`log4j-slf4j2-impl` 依赖。
2. 打开 `src/test/java/com/lansq/spring/UserServiceSpringTest.java`，看 `@SpringJUnitConfig` 和 `@Autowired`。
3. 打开 `src/main/resources/log4j2.xml`，看控制台、普通文件、滚动文件 3 种日志输出配置。
4. 运行 `UserServiceSpringTest`，控制台会输出业务执行信息和 Log4j2 日志。
5. 运行后查看项目根目录的 `file.log`，确认日志也写入了文件。
6. 运行 `IocDemo`、`DiDemo`、`XmlIocDemo`、`XmlDiDemo`，看 Spring 创建对象和注入依赖。

## Spring AOP 和 JUnit5 必须会

1. 打开 `pom.xml`，看 `aspectjrt`、`aspectjweaver` 依赖。
2. 打开 `src/main/java/com/lansq/spring/aop/SpringConfig.java`，看 `@EnableAspectJAutoProxy`。
3. 打开 `src/main/java/com/lansq/spring/aop/TxManager.java`，看 `@Aspect`、`@Pointcut`、`@Around`。
4. 打开 `src/test/java/com/lansq/spring/aop/UserServiceAopTest.java`，运行测试看 AOP 代理和事务打印。
5. 打开 `src/test/java/com/lansq/spring/junit/CalculatorTest.java`，运行测试看 JUnit5 生命周期注解执行顺序。

## SpringMVC 入门必须会

1. 打开 `pom.xml`，看 `packaging` 是 `war`，并且有 `spring-webmvc`、`jakarta.servlet-api` 依赖。
2. 打开 `src/main/java/com/lansq/springmvc/config/MyWebAppInitializer.java`，看它如何注册 `DispatcherServlet`。
3. 打开 `src/main/java/com/lansq/springmvc/config/WebConfig.java`，看 `@EnableWebMvc`、Controller 扫描、JSP 视图解析器和静态资源映射。
4. 打开 `src/main/java/com/lansq/springmvc/controller/HelloController.java`，看 `/hello` 返回 JSP，`/hello-text` 返回普通文本。
5. 打开 `src/main/webapp/WEB-INF/views/hello.jsp`，看页面如何显示 Controller 放进 Model 的 `message`。
6. 运行 `src/test/java/com/lansq/springmvc/HelloControllerTest.java`，不用启动 Tomcat 也能先验证 Controller。
7. 用 Tomcat 10 部署生成的 war 后，访问 `http://localhost:8088/newproject2/hello`。

## SpringMVC 请求参数必须会

1. 打开 `src/main/java/com/lansq/springmvc/controller/TestController.java`。
2. `/test1?username=zhangsan`：用 `HttpServletRequest` 读取请求参数。
3. `/test2?username=lisi&age=18`：用 `@RequestParam` 接普通参数，并自动把字符串转成 `Integer`。
4. `/test4?id=7&username=wangwu&age=20&ids=1&ids=2`：用 `User` 对象接收同名请求参数。
5. `/test5?ids=1&ids=2&ids=3`：用数组接收多个同名参数。
6. `/delete/99`：用 `@PathVariable` 接收路径里的参数。
7. 运行 `src/test/java/com/lansq/springmvc/TestControllerTest.java`，不用启动 Tomcat 也能验证这些参数绑定。

## Spring Boot 3 入门必须会

1. 打开 `spring-boot-demo/pom.xml`，看 `spring-boot-starter-parent` 和 `spring-boot-starter-web`。
2. 打开 `spring-boot-demo/src/main/java/com/lansq/boot/BootApplication.java`，看 `@SpringBootApplication`。
3. 打开 `spring-boot-demo/src/main/java/com/lansq/boot/controller/HelloController.java`，看 `@RestController` 和 `@GetMapping`。
4. 打开 `spring-boot-demo/src/main/resources/application.yml`，看内置 Tomcat 的 `server.port`。
5. 运行 `BootApplication`，访问 `http://localhost:8080/hi?name=zhangsan` 和 `http://localhost:8080/list`。

## Spring Boot 整合 MyBatis-Plus 必须会

1. 打开 `spring-boot-demo/pom.xml`，看 `mybatis-plus-spring-boot3-starter`、`mysql-connector-j` 依赖。
2. 打开 `spring-boot-demo/src/main/java/com/lansq/boot/BootApplication.java`，看 `@MapperScan("com.lansq.boot.mapper")`。
3. 打开 `spring-boot-demo/src/main/java/com/lansq/boot/entity/Dept.java`，看实体类如何对应 `dept2` 表。
4. 打开 `spring-boot-demo/src/main/java/com/lansq/boot/mapper/DeptMapper.java`，看继承 `BaseMapper<Dept>` 后就有基础 CRUD。
5. 打开 `spring-boot-demo/src/main/java/com/lansq/boot/service/DeptService.java` 和 `spring-boot-demo/src/main/java/com/lansq/boot/service/impl/DeptServiceImpl.java`，看 Service 层怎么继承 MyBatis-Plus。
6. 打开 `spring-boot-demo/src/main/java/com/lansq/boot/controller/DeptController.java`，看 `/dept` 查询部门列表。
7. 执行 `spring-boot-demo/sql/dept.sql` 后运行 `BootApplication`，访问 `http://localhost:8080/dept`。

## Spring Boot MyBatis-Plus 实体映射必须会

1. `Dept` 类上 `@TableName("dept2")`：Java 类名和数据库表名不一致时，用它指定表名。
2. `deptId` 上 `@TableId(type = IdType.AUTO)`：字段不是默认 `id` 时，用它指定主键和自增策略。
3. `deptId`、`deptName`、`deptLoc` 会默认映射到 `dept_id`、`dept_name`、`dept_loc`。
4. `application.yml` 里的 `map-underscore-to-camel-case` 默认是 `true`，一般不用关。
5. 字段名完全对不上时，用 `@TableField("数据库列名")`。

## Spring Boot 数据库登录和 Apipost 必须会

1. 打开 `csi-backend/pom.xml`，看 Spring Boot、MyBatis-Plus、MySQL 驱动依赖。
2. 执行 `csi-backend/sql/csi_employee.sql`，准备 `csi_employee` 数据库和 `employee` 表。
3. 打开 `csi-backend/src/main/resources/application.yaml`，看端口 `9000` 和数据库连接。
4. 打开 `csi-backend/src/main/java/com/example/csi/mapper/EmployeeMapper.java`，看 `@Select` 登录查询。
5. 打开 `csi-backend/src/main/java/com/example/csi/service/impl/EmployeeServiceImpl.java`，看登录业务判断。
6. 打开 `csi-backend/src/main/java/com/example/csi/controller/AuthController.java`，看 `/login1` 和 `/login`。
7. 用 Apipost 或浏览器访问 `http://localhost:9000/login1?username=admin&password=admin123`。

## IDEA Git 必须会

1. Mac 上不用安装老师压缩包里的 Windows 安装程序，本机已经有 Git。
2. IDEA 打开项目后，底部或左侧点 `Git` 可以看文件变化。
3. 绿色/蓝色/红色文件分别表示新增、修改、删除。
4. 第一次提交前先确认 `.gitignore`，不要提交 `target/`、`.idea/`、`.DS_Store`。
5. 常用流程：修改代码 -> `git status` 查看 -> `git add` 暂存 -> `git commit` 提交。
6. IDEA 里对应操作是：右键项目 -> `Git` -> `Commit Directory...`。
7. 查看提交记录：IDEA 底部 `Git` -> `Log`，或命令行执行 `git log --oneline`。
