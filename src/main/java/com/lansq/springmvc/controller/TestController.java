package com.lansq.springmvc.controller;

import com.lansq.springmvc.domain.User;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.Arrays;

@Controller
@ResponseBody
public class TestController {
  @RequestMapping("/test1")
  public String test1(HttpServletRequest request, HttpSession session) {
    return "username=" + request.getParameter("username")
        + ", session=" + (session != null)
        + ", servletContext=" + (request.getServletContext() != null);
  }

  @RequestMapping("/test2")
  public String test2(@RequestParam("username") String username, @RequestParam("age") Integer age) {
    User user = new User();
    user.setUsername(username);
    user.setAge(age);
    return user.toString();
  }

  @RequestMapping("/test4")
  public String test4(User user) {
    return user.toString();
  }

  @RequestMapping("/test5")
  public String test5(Long[] ids) {
    return Arrays.asList(ids).toString();
  }

  @RequestMapping("/delete/{id}")
  public String delete(@PathVariable("id") Long id) {
    return "delete:" + id;
  }
}
