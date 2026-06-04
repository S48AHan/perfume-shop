package com.perfume.backend;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class ProductController {

    @GetMapping("/api/health")
    public String health() {
        return "Perfume backend is running";
    }
}
