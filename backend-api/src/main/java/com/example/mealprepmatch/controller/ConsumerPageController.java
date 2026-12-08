package com.example.mealprepmatch.controller;
 
import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
 
import com.example.mealprepmatch.entity.DietTags;
import com.example.mealprepmatch.entity.Meal;
import com.example.mealprepmatch.entity.MealPlan;
import com.example.mealprepmatch.entity.Review;
import com.example.mealprepmatch.repository.ReviewRepo;
import com.example.mealprepmatch.service.AddMealsService;
import com.example.mealprepmatch.service.MealPlanService;
import com.example.mealprepmatch.service.ReviewService;

import jakarta.servlet.http.HttpSession;
 
@Controller
public class ConsumerPageController {
 
    private final AddMealsService addMealsService;
    private final MealPlanService mealPlanService;
    private final ReviewService reviewService;
    private final ReviewRepo reviewRepo;
 
    public ConsumerPageController(AddMealsService addMealsService, MealPlanService mealPlanService,
                                  ReviewService reviewService, ReviewRepo reviewRepo) {
        this.addMealsService = addMealsService;
        this.mealPlanService = mealPlanService;
        this.reviewService = reviewService;
        this.reviewRepo = reviewRepo;
    }
 
    @GetMapping({"/", "/index"})
    public String home() {
        return "index";
    }
 
    @GetMapping("/meals")
    public String browseMeals(@RequestParam(required = false) DietTags tag,
                              HttpSession session, Model model) {
        if (session.getAttribute("consumerId") == null) return "redirect:/login";
 
        List<Meal> meals = addMealsService.getAllMeals();
        if (tag != null) {
            meals = meals.stream().filter(m -> m.getDietTags().contains(tag)).toList();
            model.addAttribute("selectedTag", tag.name());
        }
        model.addAttribute("meals", meals);
        model.addAttribute("dietTagOptions", DietTags.values());
        return "consumer/browse-meals";
    }
 
    @GetMapping("/meal-plans")
    public String showPlan(HttpSession session, Model model) {
        Long consumerId = (Long) session.getAttribute("consumerId");
        if (consumerId == null) return "redirect:/login";
 
        List<MealPlan> plans = mealPlanService.listForConsumer(consumerId);
        model.addAttribute("planMeals",
                plans.isEmpty() ? List.of() : plans.get(0).getMealsThisWeek());
        return "consumer/my-plan";
    }
 
    @PostMapping("/meal-plans/meals/{mealId}")
    public String addToPlan(@PathVariable Long mealId, HttpSession session,
                            RedirectAttributes redirect) {
        Long consumerId = (Long) session.getAttribute("consumerId");
        if (consumerId == null) return "redirect:/login";
 
        List<MealPlan> plans = mealPlanService.listForConsumer(consumerId);
        if (plans.isEmpty()) {
            MealPlan defaults = new MealPlan();
            defaults.setWeeks(1);
            defaults.setDescription("My meal plan");
            defaults.setCalories(0);
            mealPlanService.create(consumerId, List.of(mealId), defaults);
        } else if (inPlan(consumerId, mealId)) {
            redirect.addFlashAttribute("message", "That meal is already in your plan.");
            return "redirect:/plan";
        } else {
            mealPlanService.addMeal(plans.get(0).getId(), mealId);
        }
        redirect.addFlashAttribute("message", "Meal added to your plan.");
        return "redirect:/consumer/my-plan";
    }
 
    @GetMapping("/meals/{mealId}/reviews")
    public String showReviews(@PathVariable Long mealId, HttpSession session, Model model) {
        Long consumerId = (Long) session.getAttribute("consumerId");
        model.addAttribute("meal", addMealsService.getMealById(mealId));
        model.addAttribute("reviews", reviewRepo.findByMealId(mealId));
        model.addAttribute("canReview", consumerId != null && inPlan(consumerId, mealId));
        return "consumer/meal-reviews";
    }
 
    @PostMapping("/meals/{mealId}/reviews")
    public String addReview(@PathVariable Long mealId, @RequestParam int rating,
                            @RequestParam String comment, HttpSession session,
                            RedirectAttributes redirect) {
        Long consumerId = (Long) session.getAttribute("consumerId");
        if (consumerId == null) return "redirect:/login";
        if (!inPlan(consumerId, mealId)) throw new ResponseStatusException(HttpStatus.FORBIDDEN);
        if (rating < 1 || rating > 5 || comment.length() > 255) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST);
        }
 
        Meal meal = addMealsService.getMealById(mealId);
        Review review = new Review();
        review.setRating(rating);
        review.setComment(comment);
        review.setMeal(meal);
        reviewService.addReview(meal.getChef().getId(), consumerId, review);
 
        redirect.addFlashAttribute("message", "Review posted.");
        return "redirect:/meals/" + mealId + "/reviews";
    }
 
    private boolean inPlan(Long consumerId, Long mealId) {
        return mealPlanService.listForConsumer(consumerId).stream()
                .flatMap(plan -> plan.getMealsThisWeek().stream())
                .anyMatch(meal -> meal.getId().equals(mealId));
    }
}
