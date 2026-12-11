package com.sheerabdhi.aisoc.repository;

import com.sheerabdhi.aisoc.entity.Incident;
import org.springframework.data.jpa.repository.JpaRepository;

public interface IncidentRepository extends JpaRepository<Incident, Long> {
}