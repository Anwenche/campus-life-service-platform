package com.lansq.mybatis;

import com.mysql.cj.jdbc.AbandonedConnectionCleanupThread;
import org.apache.ibatis.io.Resources;
import org.apache.ibatis.mapping.BoundSql;
import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import java.io.InputStream;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

public class DynamicSqlDemo {
  public static void main(String[] args) throws Exception {
    try (InputStream inputStream = Resources.getResourceAsStream("mybatis-config.xml")) {
      SqlSessionFactory sqlSessionFactory = new SqlSessionFactoryBuilder().build(inputStream);
      Configuration configuration = sqlSessionFactory.getConfiguration();

      printSql(configuration, "queryByMinSalary", new EmpQuery(new BigDecimal("5000"), null));
      printSql(configuration, "queryBySalaryRange", new EmpQuery(new BigDecimal("6000"), new BigDecimal("8000")));
      printSql(configuration, "queryByWhere", new EmpQuery(null, new BigDecimal("7000"), null, "张"));
      printSql (configuration, "updateSelective", new Emp(1L, "张三", new BigDecimal("7000"), null));
      printSql(configuration, "deleteByIds", Map.of("ids", List.of(1L, 2L, 3L)));
      printSql(configuration, "insertBatch", Map.of("emps", List.of(
          new Emp(1L, "张三", new BigDecimal("5000"), 1L),
          new Emp(2L, "李四", new BigDecimal("6500"), 1L)
      )));
    } finally {
      AbandonedConnectionCleanupThread.checkedShutdown();
    }
  }

  private static void printSql(Configuration configuration, String methodName, Object parameter) {
    BoundSql boundSql = configuration
        .getMappedStatement("com.lansq.mybatis.EmpMapper." + methodName)
        .getBoundSql(parameter);
    String sql = boundSql.getSql()
        .replaceAll("\\s+", " ")
        .replaceAll("\\(\\s+", "(")
        .replaceAll("\\s+\\)", ")")
        .replaceAll("\\s+,", ",")
        .trim();
    System.out.println(methodName + ": " + sql);
  }
}
