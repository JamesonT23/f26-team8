package com.example.mealprepmatch.controller;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.validation.Valid;

import com.example.mealprepmatch.entity.BlacklistTags;
import com.example.mealprepmatch.entity.Chef;
import com.example.mealprepmatch.entity.DietTags;
import com.example.mealprepmatch.entity.Meal;
import com.example.mealprepmatch.entity.Review;
import com.example.mealprepmatch.service.AddMealsService;
import com.example.mealprepmatch.service.ChefProfile;
import com.example.mealprepmatch.service.ReviewService;

import jakarta.validation.Valid;

@Controller
public class ProviderPageController {

    private final AddMealsService addMealsService;
    private final ChefProfile chefProfile;
    private final ReviewService reviewService;

    public ProviderPageController(
            AddMealsService addMealsService,
            ChefProfile chefProfile,
            ReviewService reviewService) {
        this.addMealsService = addMealsService;
        this.chefProfile = chefProfile;
        this.reviewService = reviewService;
    }

    // Provider Registration Page
    @GetMapping("/provider/register")
    public String showRegistrationForm(Model model) {
        model.addAttribute("chef", new Chef());
        return "provider-register";
    }

    // Register a New Provider
    @PostMapping("/provider/register")
    public String registerChef(
            @Valid @ModelAttribute("chef") Chef chef,
            BindingResult result,
            @RequestParam("confirmPassword") String confirmPassword,
            Model model) {

        if (result.hasErrors()) {
            model.addAttribute("errors", true);
            return "provider-register";
        }

        if (!chef.getPassword().equals(confirmPassword)) {
            model.addAttribute("errors", true);
            model.addAttribute("passwordError", "Passwords do not match.");
            return "provider-register";
        }

        Chef savedChef = chefProfile.createChef(chef);

        return "redirect:/provider/" + savedChef.getId() + "/dashboard";
    }

    // Provider Dashboard
    @GetMapping("/provider/{chefId}/dashboard")
    public String showDashboard(
            @PathVariable Long chefId,
            Model model) {

        Chef chef = chefProfile.getChefById(chefId);
        List<Meal> meals = addMealsService.getMealsByChef(chefId);

        List<Review> allReviews = reviewService.getReviewsByChef(chefId);

        double averageRating = allReviews.stream()
                .filter(review -> review.getRating() != null)
                .mapToInt(Review::getRating)
                .average()
                .orElse(0.0);

        List<Review> recentReviews = new ArrayList<>(allReviews);

        recentReviews.sort(
                Comparator.comparing(
                        Review::getId,
                        Comparator.nullsLast(Comparator.reverseOrder())));

        if (recentReviews.size() > 3) {
            recentReviews = new ArrayList<>(
                    recentReviews.subList(0, 3));
        }

        model.addAttribute("chef", chef);
        model.addAttribute("meals", meals);
        model.addAttribute("reviews", recentReviews);
        model.addAttribute(
                "averageRating",
                String.format(Locale.US, "%.1f", averageRating));

        return "provider-dashboard";
    }

    // Provider About Me Page
    @GetMapping("/provider/{chefId}/about")
    public String showAboutMe(
            @PathVariable Long chefId,
            Model model) {

        Chef chef = chefProfile.getChefById(chefId);

        model.addAttribute("chef", chef);

        return "provider-about";
    }

    // Provider Meal Catalog
    @GetMapping("/provider/{chefId}/meals")
    public String showMeals(
            @PathVariable Long chefId,
            Model model) {

        model.addAttribute("chef", chefProfile.getChefById(chefId));
        model.addAttribute(
                "meals",
                addMealsService.getMealsByChef(chefId));

        return "provider-meals";
    }

    // Add Meal Form
    @GetMapping("/provider/{chefId}/meals/new")
    public String showAddMealForm(
            @PathVariable Long chefId,
            Model model) {

        model.addAttribute("chef", chefProfile.getChefById(chefId));
        model.addAttribute("dietTagOptions", DietTags.values());
        model.addAttribute("blacklistTagOptions", BlacklistTags.values());
        return "add-meal";
    }

    // Save a New Meal
    @PostMapping("/provider/{chefId}/meals")
    public String addMeal(
            @PathVariable Long chefId,
            @ModelAttribute Meal meal) {

        addMealsService.addMeal(chefId, meal);

        return "redirect:/provider/" + chefId + "/meals";
    }

    // Meal Details Page
    @GetMapping("/provider/meals/{mealId}")
    public String showMealDetails(
            @PathVariable Long mealId,
            Model model) {

        Meal meal = addMealsService.getMealById(mealId);

        model.addAttribute("meal", meal);

        return "meal-details";
    }
}
