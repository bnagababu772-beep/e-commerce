package com.portfolio.retail;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.List;
import java.util.Map;

@SpringBootApplication
@RestController
public class RetailApplication {
  public static void main(String[] args) { SpringApplication.run(RetailApplication.class, args); }
  @GetMapping("/health") public Map<String,String> health() { return Map.of("status", "UP"); }
  @GetMapping("/api/products") public List<Map<String,Object>> products() {
    return List.of(Map.of("id", 101, "name", "Demo headphones", "price", 49.99), Map.of("id", 102, "name", "Demo keyboard", "price", 79.00));
  }
}