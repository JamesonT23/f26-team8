package com.example.mealprepmatch.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.mealprepmatch.entity.Consumer;

public interface ConsumerRepo extends JpaRepository<Consumer, Long> {
    boolean existsByEmailIgnoreCase(String email);
    
    Optional<Consumer> findByEmailIgnoreCase(String email);
}
