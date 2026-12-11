package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import org.springframework.stereotype.Service;

@Service
public class ThreatDetectionService {

    public String detectThreat(SecurityLog log) {

        // Rule 1: Failed login detection
        if ("FAILED_LOGIN".equalsIgnoreCase(log.getEventType())) {
            return "Threat detected: Failed login attempt";
        }

        // Rule 2: High severity event
        if ("HIGH".equalsIgnoreCase(log.getSeverity())) {
            return "Threat detected: High severity security event";
        }

        // Rule 3: Critical severity event
        if ("CRITICAL".equalsIgnoreCase(log.getSeverity())) {
            return "Threat detected: Critical security event";
        }

        // No threat detected
        return "No threat detected";
    }
}