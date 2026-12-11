package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.service.AutomatedResponseService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/response")
public class AutomatedResponseController {

    private final AutomatedResponseService automatedResponseService;

    public AutomatedResponseController(
            AutomatedResponseService automatedResponseService) {
        this.automatedResponseService = automatedResponseService;
    }

    @PostMapping("/{incidentId}")
    public String respond(@PathVariable Long incidentId) {
        return automatedResponseService.respondToIncident(incidentId);
    }
}