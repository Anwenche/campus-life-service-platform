package com.anwenche.csi.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

  @Bean
  public OpenAPI customOpenAPI() {
    return new OpenAPI()
        .info(new Info()
            .title("校园便利服务平台接口文档")
            .description("校园服务、订单、内容、通告与签到接口文档")
            .version("v1.0")
            .contact(new Contact()
                .name("校园服务平台开发组")
                .email("campus-service@example.com")));
  }
}
