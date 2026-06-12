package com.lansq.mybatis;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import java.io.IOException;
import java.io.InputStream;

public class MyBatisUtils {
  private static final SqlSessionFactory SQL_SESSION_FACTORY = buildSqlSessionFactory();

  private MyBatisUtils() {
  }

  public static SqlSession getSqlSession() {
    return SQL_SESSION_FACTORY.openSession();
  }

  private static SqlSessionFactory buildSqlSessionFactory() {
    try (InputStream inputStream = Resources.getResourceAsStream("mybatis-config.xml")) {
      return new SqlSessionFactoryBuilder().build(inputStream);
    } catch (IOException e) {
      throw new ExceptionInInitializerError(e);
    }
  }
}
