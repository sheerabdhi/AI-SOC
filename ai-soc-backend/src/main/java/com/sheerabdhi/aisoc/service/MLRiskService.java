package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
public class MLRiskService {

    private final MachineLearningAnomalyService machineLearningAnomalyService;
    private final RiskScoreService riskScoreService;

    public MLRiskService(
            MachineLearningAnomalyService machineLearningAnomalyService,
            RiskScoreService riskScoreService) {

        this.machineLearningAnomalyService = machineLearningAnomalyService;
        this.riskScoreService = riskScoreService;
    }

    public Map<String, Object> calculateMLRisk(SecurityLog log) {

        Map<String, Object> mlResult =
                machineLearningAnomalyService.analyze(log);

        int baseRiskScore =
                riskScoreService.calculateRiskScore(log);

        int finalRiskScore = baseRiskScore;

        if ("ANOMALY".equals(mlResult.get("prediction"))) {
            finalRiskScore = Math.min(100, baseRiskScore + 20);
        }

        mlResult.put("baseRiskScore", baseRiskScore);
        mlResult.put("finalRiskScore", finalRiskScore);

        return mlResult;
    }
}