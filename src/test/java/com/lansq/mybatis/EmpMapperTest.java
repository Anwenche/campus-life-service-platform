package com.lansq.mybatis;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.mapping.BoundSql;
import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.junit.BeforeClass;
import org.junit.Test;

import java.io.InputStream;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import static org.junit.Assert.assertEquals;

public class EmpMapperTest {
  private static Configuration configuration;

  @BeforeClass
  public static void init() throws Exception {
    try (InputStream inputStream = Resources.getResourceAsStream("mybatis-config.xml")) {
      SqlSessionFactory sqlSessionFactory = new SqlSessionFactoryBuilder().build(inputStream);
      configuration = sqlSessionFactory.getConfiguration();
    }
  }

  @Test
  public void getEmpsUsesNestedResultMap() {
    String sql = sql("getEmps", null);

    assertEquals(
        "select e.id, e.name, e.salary, e.dept_id, d.id dept_id_alias, d.name dept_name from emp e left join dept d on e.dept_id = d.id",
        sql
    );
  }

  @Test
  public void getEmps2UsesAnnotationNestedResultMap() {
    String sql = sql("getEmps2", null);

    assertEquals(
        "select e.id, e.name, e.salary, e.dept_id, d.name dname from emp e left join dept d on e.dept_id = d.id",
        sql
    );
  }

  @Test
  public void getEmps3UsesNestedSelect() {
    String sql = sql("getEmps3", null);

    assertEquals("select id, name, salary, dept_id from emp", sql);
  }

  @Test
  public void getEmps4UsesAnnotationNestedSelect() {
    String sql = sql("getEmps4", null);

    assertEquals("select id, name, salary, dept_id from emp", sql);
  }

  @Test
  public void queryByMinSalaryUsesIf() {
    EmpQuery query = new EmpQuery(new BigDecimal("5000"), null);
    String sql = sql("queryByMinSalary", query);

    assertEquals("select id, name, salary, dept_id from emp where salary >= ?", sql);
  }

  @Test
  public void queryBySalaryRangeUsesMultipleIfTags() {
    EmpQuery query = new EmpQuery(new BigDecimal("6000"), new BigDecimal("8000"));
    String sql = sql("queryBySalaryRange", query);

    assertEquals(
        "select id, name, salary, dept_id from emp where 1 = 1 and salary >= ? and salary <= ?",
        sql
    );
  }

  @Test
  public void queryByWhereTrimsLeadingAnd() {
    EmpQuery query = new EmpQuery(null, new BigDecimal("7000"), null, "张");
    String sql = sql("queryByWhere", query);

    assertEquals(
        "select id, name, salary, dept_id from emp WHERE salary <= ? and name like concat('%', ?, '%')",
        sql
    );
  }

  @Test
  public void queryByWhereOmitsWhereWhenNoConditionExists() {
    EmpQuery query = new EmpQuery();
    String sql = sql("queryByWhere", query);

    assertEquals("select id, name, salary, dept_id from emp", sql);
  }

  @Test
  public void updateSelectiveUsesSetAndTrimsTrailingComma() {
    Emp emp = new Emp(1L, "张三", new BigDecimal("7000"), null);
    String sql = sql("updateSelective", emp);

    assertEquals("update emp SET name = ?, salary = ? where id = ?", sql);
  }

  @Test
  public void deleteByIdsUsesForeach() {
    String sql = sql("deleteByIds", Map.of("ids", List.of(1L, 2L, 3L)));

    assertEquals("delete from emp where id in (?, ?, ?)", sql);
  }

  @Test
  public void insertBatchUsesForeach() {
    List<Emp> emps = List.of(
        new Emp(1L, "张三", new BigDecimal("5000"), 1L),
        new Emp(2L, "李四", new BigDecimal("6500"), 1L)
    );
    String sql = sql("insertBatch", Map.of("emps", emps));

    assertEquals(
        "insert into emp (id, name, salary, dept_id) values (?, ?, ?, ?), (?, ?, ?, ?)",
        sql
    );
  }

  private String sql(String statementId, Object parameter) {
    BoundSql boundSql = configuration
        .getMappedStatement("com.lansq.mybatis.EmpMapper." + statementId)
        .getBoundSql(parameter);
    return boundSql.getSql()
        .replaceAll("\\s+", " ")
        .replaceAll("\\(\\s+", "(")
        .replaceAll("\\s+\\)", ")")
        .replaceAll("\\s+,", ",")
        .trim();
  }
}
