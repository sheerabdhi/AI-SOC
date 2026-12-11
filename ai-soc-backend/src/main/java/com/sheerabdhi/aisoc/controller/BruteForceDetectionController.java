package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.service.BruteForceDetectionService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/bruteforce")
public class BruteForceDetectionController {

    private final BruteForceDetectionService bruteForceDetectionService;

    public BruteForceDetectionController(
            BruteForceDetectionService bruteForceDetectionService) {
        this.bruteForceDetectionService = bruteForceDetectionService;
    }

    @GetMapping("/check")
    public String checkBruteForce(@RequestParam String ipAddress) {
        return bruteForceDetectionService.detectBruteForce(ipAddress);
    }
}