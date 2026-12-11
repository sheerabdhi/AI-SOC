package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.service.MLRiskService;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/ml-risk")
public class MLRiskController {

    private final MLRiskService mlRiskService;

    public MLRiskController(MLRiskService mlRiskService) {
        this.mlRiskService = mlRiskService;
    }

    @PostMapping("/calculate")
    public Map<String, Object> calculateRisk(@RequestBody SecurityLog log) {
        return mlRiskService.calculateMLRisk(log);
    }
}