package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import org.springframework.stereotype.Service;

@Service
public class RiskScoreService {

    public int calculateRiskScore(SecurityLog log) {

        if ("CRITICAL".equalsIgnoreCase(log.getSeverity())) {
            return 100;
        }

        if ("HIGH".equalsIgnoreCase(log.getSeverity())) {
            return 80;
        }

        if ("MEDIUM".equalsIgnoreCase(log.getSeverity())) {
            return 50;
        }

        if ("LOW".equalsIgnoreCase(log.getSeverity())) {
            return 20;
        }

        return 0;
    }
}