package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.Alert;
import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.service.AutomaticAlertService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/automatic-alert")
public class AutomaticAlertController {

    private final AutomaticAlertService automaticAlertService;

    public AutomaticAlertController(
            AutomaticAlertService automaticAlertService) {
        this.automaticAlertService = automaticAlertService;
    }

    @PostMapping("/analyze")
    public Alert analyze(@RequestBody SecurityLog log) {

        return automaticAlertService.analyzeAndCreateAlert(log);
    }
}