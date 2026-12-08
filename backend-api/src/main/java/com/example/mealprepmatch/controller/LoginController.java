package com.example.mealprepmatch.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.mealprepmatch.repository.ConsumerRepo;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class LoginController {

    private final ConsumerRepo consumerRepo;

    public LoginController(ConsumerRepo consumerRepo) {
        this.consumerRepo = consumerRepo;
    }

    @GetMapping("/login")
    public String showLogin() {
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String email, @RequestParam String password,
                        HttpServletRequest request) {
        var consumer = consumerRepo.findByEmailIgnoreCase(email)
                .filter(c -> c.getPassword().equals(password));
        if (consumer.isEmpty()) return "redirect:/login?error";

        request.getSession();
        request.changeSessionId();
        request.getSession().setAttribute("consumerId", consumer.get().getId());
        return "redirect:/ui/consumers/profile";
    }

    @PostMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/index";
    }
}