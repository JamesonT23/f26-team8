package com.example.mealprepmatch.controller;
 
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import jakarta.servlet.http.HttpSession;
 
@ControllerAdvice
public class GlobalModelAttributes {
 
    // Makes loggedIn available to every page
    @ModelAttribute("loggedIn")
    public boolean loggedIn(HttpSession session) {
        return session.getAttribute("consumerId") != null;
    }
}
 