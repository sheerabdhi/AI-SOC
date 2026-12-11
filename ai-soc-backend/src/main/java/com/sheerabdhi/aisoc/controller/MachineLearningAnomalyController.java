

package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.service.MachineLearningAnomalyService;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/ml")
public class MachineLearningAnomalyController {

    private final MachineLearningAnomalyService machineLearningAnomalyService;

    public MachineLearningAnomalyController(
            MachineLearningAnomalyService machineLearningAnomalyService) {
        this.machineLearningAnomalyService = machineLearningAnomalyService;
    }

    @PostMapping("/analyze")
    public Map<String, Object> analyze(@RequestBody SecurityLog log) {
        return machineLearningAnomalyService.analyze(log);
    }
}