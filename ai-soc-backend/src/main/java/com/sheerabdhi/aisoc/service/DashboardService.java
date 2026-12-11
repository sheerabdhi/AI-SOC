package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.Alert;
import com.sheerabdhi.aisoc.entity.Incident;
import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.AlertRepository;
import com.sheerabdhi.aisoc.repository.IncidentRepository;
import com.sheerabdhi.aisoc.repository.SecurityLogRepository;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class DashboardService {

    private final SecurityLogRepository securityLogRepository;
    private final AlertRepository alertRepository;
    private final IncidentRepository incidentRepository;

    public DashboardService(
            SecurityLogRepository securityLogRepository,
            AlertRepository alertRepository,
            IncidentRepository incidentRepository) {

        this.securityLogRepository = securityLogRepository;
        this.alertRepository = alertRepository;
        this.incidentRepository = incidentRepository;
    }

    public Map<String, Object> getDashboardStats() {

        List<SecurityLog> logs = securityLogRepository.findAll();
        List<Alert> alerts = alertRepository.findAll();
        List<Incident> incidents = incidentRepository.findAll();

        long highRiskLogs = logs.stream()
                .filter(log -> "HIGH".equalsIgnoreCase(log.getSeverity())
                        || "CRITICAL".equalsIgnoreCase(log.getSeverity()))
                .count();

        long openAlerts = alerts.stream()
                .filter(alert -> "OPEN".equalsIgnoreCase(alert.getStatus()))
                .count();

        long openIncidents = incidents.stream()
                .filter(incident -> "OPEN".equalsIgnoreCase(incident.getStatus()))
                .count();


        long containedIncidents = incidents.stream()
        .filter(incident -> "CONTAINED".equalsIgnoreCase(incident.getStatus()))
        .count();


        double averageAlertRisk = alerts.stream()
        .mapToInt(Alert::getRiskScore)
        .average()
        .orElse(0.0);

        Map<String, Object> stats = new HashMap<>();

        stats.put("totalLogs", logs.size());
        stats.put("totalAlerts", alerts.size());
        stats.put("totalIncidents", incidents.size());
        stats.put("highRiskLogs", highRiskLogs);
        stats.put("openAlerts", openAlerts);
        stats.put("openIncidents", openIncidents);

        stats.put("containedIncidents", containedIncidents);
        stats.put("averageAlertRisk", averageAlertRisk);
        return stats;
    }
}