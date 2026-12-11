/*package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.Incident;
import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.service.AutomaticIncidentService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/automatic-incident")
public class AutomaticIncidentController {

    private final AutomaticIncidentService automaticIncidentService;

    public AutomaticIncidentController(
            AutomaticIncidentService automaticIncidentService) {
        this.automaticIncidentService = automaticIncidentService;
    }

    @PostMapping("/analyze")
    public Incident analyze(@RequestBody SecurityLog log) {
        return automaticIncidentService.analyzeAndCreateIncident(log);
    }
}*/