/*package com.sheerabdhi.aisoc.repository;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SecurityLogRepository extends JpaRepository<SecurityLog, Long> {
}*/

package com.sheerabdhi.aisoc.repository;

import com.sheerabdhi.aisoc.entity.SecurityLog;
import org.springframework.data.jpa.repository.JpaRepository;
import java.time.LocalDateTime;

public interface SecurityLogRepository extends JpaRepository<SecurityLog, Long> {

    long countByIpAddressAndEventTypeAndCreatedAtAfter(
            String ipAddress,
            String eventType,
            LocalDateTime since
    );
}
