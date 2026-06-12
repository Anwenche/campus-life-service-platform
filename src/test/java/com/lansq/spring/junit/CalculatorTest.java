package com.lansq.spring.junit;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class CalculatorTest {
  private Calculator calculator;

  @BeforeAll
  public static void setUpBeforeAll() {
    System.out.println("1.BeforeAll: 所有测试开始前执行一次");
  }

  @BeforeEach
  public void setUp() {
    calculator = new Calculator();
    System.out.println("2.BeforeEach: 每个测试开始前执行");
  }

  @Test
  public void addReturnsSum() {
    int result = calculator.add(2, 3);

    assertEquals(5, result);
    System.out.println("3.Test: add");
  }

  @Test
  public void subtractReturnsDifference() {
    int result = calculator.subtract(5, 3);

    assertEquals(2, result);
    System.out.println("3.Test: subtract");
  }

  @AfterEach
  public void tearDown() {
    calculator = null;
    System.out.println("4.AfterEach: 每个测试结束后执行");
  }

  @AfterAll
  public static void tearDownAfterAll() {
    System.out.println("5.AfterAll: 所有测试结束后执行一次");
  }
}
