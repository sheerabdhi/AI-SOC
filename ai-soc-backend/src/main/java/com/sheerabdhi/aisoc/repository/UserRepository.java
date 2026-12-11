package com.sheerabdhi.aisoc.repository;

import com.sheerabdhi.aisoc.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {

    User findByUsername(String username);
}