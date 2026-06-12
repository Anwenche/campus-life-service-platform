package com.lansq.boot;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
public class HelloControllerTest {
  @Autowired
  private MockMvc mockMvc;

  @Test
  public void hiReturnsText() throws Exception {
    mockMvc.perform(get("/hi").param("name", "zhangsan"))
        .andExpect(status().isOk())
        .andExpect(content().string("hi,zhangsan"));
  }

  @Test
  public void listReturnsUsersAsJson() throws Exception {
    mockMvc.perform(get("/list"))
        .andExpect(status().isOk())
        .andExpect(jsonPath("$[0].id").value(1))
        .andExpect(jsonPath("$[0].username").value("test1"))
        .andExpect(jsonPath("$[1].age").value(21));
  }
}
