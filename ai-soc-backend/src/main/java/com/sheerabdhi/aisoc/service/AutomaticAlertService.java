/*package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.Alert;
import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.AlertRepository;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
public class AutomaticAlertService {

    private final MLRiskService mlRiskService;
    private final AlertRepository alertRepository;

    public AutomaticAlertService(
            MLRiskService mlRiskService,
            AlertRepository alertRepository) {

        this.mlRiskService = mlRiskService;
        this.alertRepository = alertRepository;
    }

    public Alert analyzeAndCreateAlert(SecurityLog log) {

        Map<String, Object> result =
                mlRiskService.calculateMLRisk(log);

        String prediction =
                (String) result.get("prediction");

        int finalRiskScore =
                ((Number) result.get("finalRiskScore")).intValue();

        if ("ANOMALY".equals(prediction)) {

            Alert alert = new Alert();

            alert.setAlertType("AI_ANOMALY");
            alert.setDescription(
                    "AI detected an anomalous security event"
            );
            alert.setIpAddress(log.getIpAddress());
            alert.setRiskScore(finalRiskScore);
            alert.setStatus("OPEN");

            return alertRepository.save(alert);
        }

        return null;
    }
}
*/

/*
OLD CODE - PRESERVED

package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.Alert;
import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.AlertRepository;
import org.springframework.stereotype.Service;
import java.util.Map;

@Service
public class AutomaticAlertService {

    private final MLRiskService mlRiskService;
    private final AlertRepository alertRepository;

    public AutomaticAlertService(
            MLRiskService mlRiskService,
            AlertRepository alertRepository) {
        this.mlRiskService = mlRiskService;
        this.alertRepository = alertRepository;
    }

    public Alert analyzeAndCreateAlert(SecurityLog log) {
        Map<String, Object> result =
                mlRiskService.calculateMLRisk(log);

        String prediction = (String) result.get("prediction");

        int finalRiskScore =
                ((Number) result.get("finalRiskScore")).intValue();

        if ("ANOMALY".equals(prediction)) {
            Alert alert = new Alert();
            alert.setAlertType("AI_ANOMALY");
            alert.setDescription(
                    "AI detected an anomalous security event"
            );
            alert.setIpAddress(log.getIpAddress());
            alert.setRiskScore(finalRiskScore);
            alert.setStatus("OPEN");

            return alertRepository.save(alert);
        }

        return null;
    }
}
*/

package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.Alert;
import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.AlertRepository;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
public class AutomaticAlertService {

    private final MLRiskService mlRiskService;
    private final AlertRepository alertRepository;

    public AutomaticAlertService(
            MLRiskService mlRiskService,
            AlertRepository alertRepository) {

        this.mlRiskService = mlRiskService;
        this.alertRepository = alertRepository;
    }

    public Alert analyzeAndCreateAlert(SecurityLog log) {

        if (log == null) {
            throw new IllegalArgumentException("Security log cannot be null");
        }

        Map<String, Object> result =
                mlRiskService.calculateMLRisk(log);

        String prediction = (String) result.get("prediction");

        if (!"ANOMALY".equals(prediction)) {
            return null;
        }

        int finalRiskScore =
                ((Number) result.get("finalRiskScore")).intValue();

        Alert alert = new Alert();
        alert.setAlertType("AI_ANOMALY");
        alert.setDescription(
                "AI detected an anomalous security event"
        );
        alert.setIpAddress(log.getIpAddress());
        alert.setRiskScore(finalRiskScore);
        alert.setStatus("OPEN");

        return alertRepository.save(alert);
    }
}
