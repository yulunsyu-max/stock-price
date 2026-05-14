package com.example.stockprice.controller;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;
import java.util.Random;

@RestController
@CrossOrigin(origins = "*") // Allow frontend to access
public class StockController {

    @GetMapping("/api/stock/{symbol}")
    public Map<String, Object> getStockPrice(@PathVariable String symbol) {
        Map<String, Object> response = new HashMap<>();
        response.put("symbol", symbol.toUpperCase());
        
        // Mocking price generation
        double price = 100 + (new Random().nextDouble() * 900);
        response.put("price", String.format("%.2f", price));
        response.put("currency", "USD");
        response.put("timestamp", System.currentTimeMillis());
        
        return response;
    }
}
