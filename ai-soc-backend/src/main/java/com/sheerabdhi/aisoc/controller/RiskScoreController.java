package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.service.RiskScoreService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/risk")
public class RiskScoreController {

    private final RiskScoreService riskScoreService;

    public RiskScoreController(RiskScoreService riskScoreService) {
        this.riskScoreService = riskScoreService;
    }

    @PostMapping("/score")
    public int calculateRiskScore(@RequestBody SecurityLog log) {
        return riskScoreService.calculateRiskScore(log);
    }
}