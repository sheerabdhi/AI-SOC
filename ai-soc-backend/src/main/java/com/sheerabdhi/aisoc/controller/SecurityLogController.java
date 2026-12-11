/*package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.SecurityLogRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/logs")
public class SecurityLogController {

    private final SecurityLogRepository securityLogRepository;

    public SecurityLogController(SecurityLogRepository securityLogRepository) {
        this.securityLogRepository = securityLogRepository;
    }

    @PostMapping
    public SecurityLog createLog(@RequestBody SecurityLog securityLog) {
        return securityLogRepository.save(securityLog);
    }

    @GetMapping
    public List<SecurityLog> getAllLogs() {
        return securityLogRepository.findAll();
    }
}*/


/*
OLD CODE - PRESERVED

package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.SecurityLogRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/logs")
public class SecurityLogController {

    private final SecurityLogRepository securityLogRepository;

    public SecurityLogController(SecurityLogRepository securityLogRepository) {
        this.securityLogRepository = securityLogRepository;
    }

    @PostMapping
    public SecurityLog createLog(@RequestBody SecurityLog securityLog) {
        return securityLogRepository.save(securityLog);
    }

    @GetMapping
    public List<SecurityLog> getAllLogs() {
        return securityLogRepository.findAll();
    }
}
*/

package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import com.sheerabdhi.aisoc.repository.SecurityLogRepository;
import com.sheerabdhi.aisoc.service.AutomaticAlertService;
import com.sheerabdhi.aisoc.service.AutomaticIncidentService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/logs")
public class SecurityLogController {

    private final SecurityLogRepository securityLogRepository;
    private final AutomaticAlertService automaticAlertService;
    private final AutomaticIncidentService automaticIncidentService;

    public SecurityLogController(
            SecurityLogRepository securityLogRepository,
            AutomaticAlertService automaticAlertService,
            AutomaticIncidentService automaticIncidentService) {

        this.securityLogRepository = securityLogRepository;
        this.automaticAlertService = automaticAlertService;
        this.automaticIncidentService = automaticIncidentService;
    }

    @PostMapping
    public SecurityLog createLog(@RequestBody SecurityLog securityLog) {

        SecurityLog savedLog = securityLogRepository.save(securityLog);

        automaticAlertService.analyzeAndCreateAlert(savedLog);
        automaticIncidentService.analyzeAndCreateIncident(savedLog);

        return savedLog;
    }

    @GetMapping
    public List<SecurityLog> getAllLogs() {
        return securityLogRepository.findAll();
    }
}
