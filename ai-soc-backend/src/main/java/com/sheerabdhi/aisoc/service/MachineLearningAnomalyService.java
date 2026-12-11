package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import org.springframework.stereotype.Service;
import smile.anomaly.IsolationForest;

import java.util.HashMap;
import java.util.Map;

@Service
public class MachineLearningAnomalyService {

    private final IsolationForest model;

    public MachineLearningAnomalyService() {

        // Initial normal-behaviour training data.
        // Features:
        // 1. Failed login flag
        // 2. Severity score
        // 3. Suspicious message flag

        double[][] normalTrainingData = {
            {0.0, 0.20, 0.0},
            {0.0, 0.22, 0.0},
            {0.0, 0.25, 0.0},
            {0.0, 0.28, 0.0},
            {0.0, 0.30, 0.0},
            {0.0, 0.32, 0.0},
            {0.0, 0.20, 0.0},
            {0.0, 0.24, 0.0},
            {0.0, 0.27, 0.0},
            {0.0, 0.29, 0.0},
            {0.0, 0.31, 0.0},
            {0.0, 0.33, 0.0}
        };

        model = IsolationForest.fit(normalTrainingData);
    }

    public Map<String, Object> analyze(SecurityLog log) {

        double[] features = {
            isFailedLogin(log) ? 1.0 : 0.0,
            getSeverityScore(log.getSeverity()),
            hasSuspiciousMessage(log) ? 1.0 : 0.0
        };

        double anomalyScore = model.score(features);

        boolean anomaly = anomalyScore > 0.58;

        Map<String, Object> result = new HashMap<>();

        result.put("model", "Isolation Forest");
        result.put("anomalyScore", Math.round(anomalyScore * 1000.0) / 1000.0);
        result.put("prediction", anomaly ? "ANOMALY" : "NORMAL");

        return result;
    }

    private boolean isFailedLogin(SecurityLog log) {
        return "FAILED_LOGIN".equalsIgnoreCase(log.getEventType());
    }

    private double getSeverityScore(String severity) {

        if ("CRITICAL".equalsIgnoreCase(severity)) {
            return 1.0;
        }

        if ("HIGH".equalsIgnoreCase(severity)) {
            return 0.8;
        }

        if ("MEDIUM".equalsIgnoreCase(severity)) {
            return 0.5;
        }

        if ("LOW".equalsIgnoreCase(severity)) {
            return 0.2;
        }

        return 0.0;
    }

    private boolean hasSuspiciousMessage(SecurityLog log) {

        if (log.getMessage() == null) {
            return false;
        }

        String message = log.getMessage().toLowerCase();

        return message.contains("multiple")
                || message.contains("attack")
                || message.contains("suspicious")
                || message.contains("unauthorized");
    }
}