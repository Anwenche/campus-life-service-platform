package com.lansq.springmvc;

import com.lansq.springmvc.controller.TestController;
import org.junit.jupiter.api.Test;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

public class TestControllerTest {
  private final MockMvc mockMvc = MockMvcBuilders.standaloneSetup(new TestController()).build();

  @Test
  public void test1ReadsServletRequestParameter() throws Exception {
    mockMvc.perform(get("/test1").param("username", "zhangsan"))
        .andExpect(status().isOk())
        .andExpect(content().string("username=zhangsan, session=true, servletContext=true"));
  }

  @Test
  public void test2ReadsRequestParamValues() throws Exception {
    mockMvc.perform(get("/test2").param("username", "lisi").param("age", "18"))
        .andExpect(status().isOk())
        .andExpect(content().string("User(id=null, username=lisi, age=18, ids=[])"));
  }

  @Test
  public void test4BindsRequestParamsToUserObject() throws Exception {
    mockMvc.perform(get("/test4")
            .param("id", "7")
            .param("username", "wangwu")
            .param("age", "20")
            .param("ids", "1", "2"))
        .andExpect(status().isOk())
        .andExpect(content().string("User(id=7, username=wangwu, age=20, ids=[1, 2])"));
  }

  @Test
  public void test5BindsRepeatedIdsToArray() throws Exception {
    mockMvc.perform(get("/test5").param("ids", "1", "2", "3"))
        .andExpect(status().isOk())
        .andExpect(content().string("[1, 2, 3]"));
  }

  @Test
  public void deleteReadsPathVariable() throws Exception {
    mockMvc.perform(get("/delete/99"))
        .andExpect(status().isOk())
        .andExpect(content().string("delete:99"));
  }
}
