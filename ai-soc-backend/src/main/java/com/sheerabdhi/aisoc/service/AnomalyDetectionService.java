/*package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import org.springframework.stereotype.Service;

@Service
public class AnomalyDetectionService {

    public String detectAnomaly(SecurityLog log) {

        int suspiciousScore = 0;

        // Failed login events are more suspicious
        if ("FAILED_LOGIN".equalsIgnoreCase(log.getEventType())) {
            suspiciousScore += 40;
        }

        // High severity increases suspicion
        if ("HIGH".equalsIgnoreCase(log.getSeverity())) {
            suspiciousScore += 30;
        }

        // Critical severity increases suspicion further
        if ("CRITICAL".equalsIgnoreCase(log.getSeverity())) {
            suspiciousScore += 50;
        }

        // Multiple failed-login message indicator
        if (log.getMessage() != null &&
                log.getMessage().toLowerCase().contains("multiple")) {
            suspiciousScore += 20;
        }

        if (suspiciousScore >= 50) {
            return "ANOMALY DETECTED";
        }

        return "NORMAL";
    }
}*/



package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import org.springframework.stereotype.Service;

import java.util.Locale;

@Service
public class AnomalyDetectionService {

    public String detectAnomaly(SecurityLog log) {

        if (log == null) {
            return "INVALID SECURITY LOG";
        }

        int suspiciousScore = 0;

        String eventType = log.getEventType() == null
                ? ""
                : log.getEventType().trim().toUpperCase(Locale.ROOT);

        String severity = log.getSeverity() == null
                ? ""
                : log.getSeverity().trim().toUpperCase(Locale.ROOT);

        String message = log.getMessage() == null
                ? ""
                : log.getMessage().toLowerCase(Locale.ROOT);

        // Failed login detection
        if ("FAILED_LOGIN".equals(eventType)) {
            suspiciousScore += 40;
        }

        // High severity detection
        if ("HIGH".equals(severity)) {
            suspiciousScore += 30;
        }

        // Critical severity detection
        if ("CRITICAL".equals(severity)) {
            suspiciousScore += 50;
        }

        // Suspicious message detection
        if (message.contains("multiple")
                || message.contains("attack")
                || message.contains("unauthorized")
                || message.contains("suspicious")
                || message.contains("brute force")) {

            suspiciousScore += 20;
        }

        if (suspiciousScore >= 50) {
            return "ANOMALY DETECTED";
        }

        return "NORMAL";
    }
}
