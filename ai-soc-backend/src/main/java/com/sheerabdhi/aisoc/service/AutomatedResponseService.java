package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.Incident;
import com.sheerabdhi.aisoc.repository.IncidentRepository;
import org.springframework.stereotype.Service;

@Service
public class AutomatedResponseService {

    private final IncidentRepository incidentRepository;

    public AutomatedResponseService(IncidentRepository incidentRepository) {
        this.incidentRepository = incidentRepository;
    }

    public String respondToIncident(Long incidentId) {

        Incident incident = incidentRepository.findById(incidentId)
                .orElse(null);

        if (incident == null) {
            return "Incident not found";
        }

        if (incident.getRiskScore() >= 80) {

            incident.setStatus("CONTAINED");
            incidentRepository.save(incident);

            return "Automated response executed: Incident "
                    + incidentId
                    + " has been contained.";
        }

        return "No automated response required for incident "
                + incidentId;
    }
}