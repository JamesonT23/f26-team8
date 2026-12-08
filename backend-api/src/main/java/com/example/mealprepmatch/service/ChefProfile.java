package com.example.mealprepmatch.service;

import java.util.List;
import java.util.Optional;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.example.mealprepmatch.entity.Chef;
import com.example.mealprepmatch.repository.ChefRepo;

@Service
public class ChefProfile {

    private final ChefRepo chefRepo;
    private final PasswordEncoder passwordEncoder;

    public ChefProfile(ChefRepo chefRepo, PasswordEncoder passwordEncoder) {
        this.chefRepo = chefRepo;
        this.passwordEncoder = passwordEncoder;
    }

    public List<Chef> getAllChefs() {
        return chefRepo.findAll();
    }

    public Chef getChefById(Long id) {
        Optional<Chef> chef = chefRepo.findById(id);

        if (chef.isPresent()) {
            return chef.get();
        } else {
            throw new NotFoundException("Chef not found");
        }
    }

    public Chef createChef(Chef chef) {
        chef.setPassword(passwordEncoder.encode(chef.getPassword()));
        return chefRepo.save(chef);
    }

    public Chef updateChef(Long id, Chef updatedChef) {
        Chef chef = getChefById(id);

        chef.setName(updatedChef.getName());
        chef.setEmail(updatedChef.getEmail());
        chef.setPhoneNumber(updatedChef.getPhoneNumber());
        chef.setBio(updatedChef.getBio());

        return chefRepo.save(chef);
    }

    public void deleteChef(Long id) {
        Chef chef = getChefById(id);
        chefRepo.delete(chef);
    }
}
