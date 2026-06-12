package com.lansq.springmvc.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class HelloController {
  @RequestMapping("/hello")
  public String hello(Model model) {
    model.addAttribute("message", "Hello SpringMVC");
    return "hello";
  }

  @ResponseBody
  @RequestMapping("/hello-text")
  public String helloText() {
    return "Hello SpringMVC";
  }
}
