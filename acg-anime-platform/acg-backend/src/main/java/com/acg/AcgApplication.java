package com.acg;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.acg.mapper")
public class AcgApplication {
    public static void main(String[] args) {
        SpringApplication.run(AcgApplication.class, args);
    }
}
