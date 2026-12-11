/*package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.Incident;
import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.IncidentRepository;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
public class AutomaticIncidentService {

    private final MLRiskService mlRiskService;
    private final IncidentRepository incidentRepository;

    public AutomaticIncidentService(
            MLRiskService mlRiskService,
            IncidentRepository incidentRepository) {

        this.mlRiskService = mlRiskService;
        this.incidentRepository = incidentRepository;
    }

    public Incident analyzeAndCreateIncident(SecurityLog log) {

        Map<String, Object> result =
                mlRiskService.calculateMLRisk(log);

        String prediction =
                (String) result.get("prediction");

        int finalRiskScore =
                ((Number) result.get("finalRiskScore")).intValue();

        if ("ANOMALY".equals(prediction)) {

            Incident incident = new Incident();

            incident.setTitle("AI Detected Security Anomaly");

            incident.setDescription(
                    "Machine learning detected an anomalous security event."
            );

            incident.setIpAddress(log.getIpAddress());
            incident.setRiskScore(finalRiskScore);
            incident.setStatus("OPEN");
            incident.setAssignedTo("SOC Analyst");

            return incidentRepository.save(incident);
        }

        return null;
    }
}
*/

package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.Incident;
import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.IncidentRepository;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
public class AutomaticIncidentService {

    private final MLRiskService mlRiskService;
    private final IncidentRepository incidentRepository;

    public AutomaticIncidentService(
            MLRiskService mlRiskService,
            IncidentRepository incidentRepository) {

        this.mlRiskService = mlRiskService;
        this.incidentRepository = incidentRepository;
    }

    public Incident analyzeAndCreateIncident(SecurityLog log) {

        if (log == null) {
            throw new IllegalArgumentException(
                    "Security log cannot be null"
            );
        }

        Map<String, Object> result =
                mlRiskService.calculateMLRisk(log);

        String prediction = (String) result.get("prediction");

        if (!"ANOMALY".equals(prediction)) {
            return null;
        }

        int finalRiskScore =
                ((Number) result.get("finalRiskScore")).intValue();

        Incident incident = new Incident();

        incident.setTitle("AI Detected Security Anomaly");
        incident.setDescription(
                "Machine learning detected an anomalous security event."
        );
        incident.setIpAddress(log.getIpAddress());
        incident.setRiskScore(finalRiskScore);
        incident.setStatus("OPEN");
        incident.setAssignedTo("SOC Analyst");

        return incidentRepository.save(incident);
    }
}
