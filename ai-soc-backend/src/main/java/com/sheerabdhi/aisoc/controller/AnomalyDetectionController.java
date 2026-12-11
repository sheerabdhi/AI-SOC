package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.service.AnomalyDetectionService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/anomaly")
public class AnomalyDetectionController {

    private final AnomalyDetectionService anomalyDetectionService;

    public AnomalyDetectionController(
            AnomalyDetectionService anomalyDetectionService) {
        this.anomalyDetectionService = anomalyDetectionService;
    }

    @PostMapping("/check")
    public String checkAnomaly(@RequestBody SecurityLog log) {
        return anomalyDetectionService.detectAnomaly(log);
    }
}