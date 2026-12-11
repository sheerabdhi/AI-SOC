package com.sheerabdhi.aisoc.service;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.SecurityLogRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BruteForceDetectionService {

    private final SecurityLogRepository securityLogRepository;

    public BruteForceDetectionService(SecurityLogRepository securityLogRepository) {
        this.securityLogRepository = securityLogRepository;
    }

    public String detectBruteForce(String ipAddress) {

        List<SecurityLog> logs = securityLogRepository.findAll();

        int failedAttempts = 0;

        for (SecurityLog log : logs) {

            if (ipAddress.equals(log.getIpAddress())
                    && "FAILED_LOGIN".equalsIgnoreCase(log.getEventType())) {

                failedAttempts++;
            }
        }

        if (failedAttempts >= 3) {
            return "Brute-force attack detected from IP: " + ipAddress;
        }

        return "No brute-force attack detected";
    }
}