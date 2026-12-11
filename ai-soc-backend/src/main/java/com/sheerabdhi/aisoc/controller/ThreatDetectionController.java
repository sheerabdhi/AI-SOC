package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.service.ThreatDetectionService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/threats")
public class ThreatDetectionController {

    private final ThreatDetectionService threatDetectionService;

    public ThreatDetectionController(ThreatDetectionService threatDetectionService) {
        this.threatDetectionService = threatDetectionService;
    }

    @PostMapping("/check")
    public String checkThreat(@RequestBody SecurityLog log) {
        return threatDetectionService.detectThreat(log);
    }
}