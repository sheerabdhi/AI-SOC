package com.sheerabdhi.aisoc.controller;

import com.sheerabdhi.aisoc.entity.User;
import com.sheerabdhi.aisoc.repository.UserRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/users")
public class UserController {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public UserController(UserRepository userRepository,
                          PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @PostMapping("/register")
    public User registerUser(@RequestBody User user) {

        user.setPassword(passwordEncoder.encode(user.getPassword()));

        return userRepository.save(user);
    }

    @PostMapping("/login")
    public String loginUser(@RequestBody User user) {

        User existingUser = userRepository.findByUsername(user.getUsername());

        if (existingUser == null) {
            return "Invalid username or password";
        }

        if (passwordEncoder.matches(user.getPassword(), existingUser.getPassword())) {
            return "Login successful! Welcome " + existingUser.getUsername();
        }

        return "Invalid username or password";
    }
}