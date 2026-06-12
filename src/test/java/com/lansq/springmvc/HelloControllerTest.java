package com.lansq.springmvc;

import com.lansq.springmvc.controller.HelloController;
import org.junit.jupiter.api.Test;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.model;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

public class HelloControllerTest {
  private final MockMvc mockMvc = MockMvcBuilders.standaloneSetup(new HelloController())
      .setViewResolvers(viewResolver())
      .build();

  private InternalResourceViewResolver viewResolver() {
    InternalResourceViewResolver resolver = new InternalResourceViewResolver();
    resolver.setPrefix("/WEB-INF/views/");
    resolver.setSuffix(".jsp");
    return resolver;
  }

  @Test
  public void helloReturnsJspViewNameAndModel() throws Exception {
    mockMvc.perform(get("/hello"))
        .andExpect(status().isOk())
        .andExpect(view().name("hello"))
        .andExpect(model().attribute("message", "Hello SpringMVC"));
  }

  @Test
  public void helloTextReturnsPlainText() throws Exception {
    mockMvc.perform(get("/hello-text"))
        .andExpect(status().isOk())
        .andExpect(content().string("Hello SpringMVC"));
  }
}
