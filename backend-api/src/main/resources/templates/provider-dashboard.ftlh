
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provider Dashboard - MealPrep Match</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet" href="/styles.css">
</head>

<body>

<div class="provider-dashboard-container">

    <!-- Navigation -->
    <nav>
        <div class="navbar">
            <a href="/" class="navbar-brand">
                <img src="/images/MealPrepMatch.png"
                     width="120"
                     height="92"
                     alt="MealPrep Match">
            </a>

            <ul class="nav-links">
                <li><a href="/">Home</a></li>
                <li><a href="/provider/${chef.id}/dashboard">Dashboard</a></li>
                <li><a href="/provider/${chef.id}/about">About Me</a></li>
                <li><a href="/provider/${chef.id}/meals">My Meals</a></li>
                <li><a href="/provider/${chef.id}/meals/new">Add a Meal</a></li>
                <li><a href="/login.html" class="btn btn-outline">Logout</a></li>
            </ul>
        </div>
    </nav>

    <main>

        <!-- Welcome Header -->
        <section class="provider-dashboard-section">

            <div class="provider-welcome">
                <h1>Welcome Back, ${chef.name}!</h1>
            </div>

            <!-- Provider Statistics -->
            <div class="provider-stats-grid">

                <div class="provider-stat-card">
                    <div class="provider-stat-number">${(meals?size)!0}</div>
                    <div class="provider-stat-label">Meals in Catalog</div>
                </div>

                <div class="provider-stat-card">
                    <div class="provider-stat-number">
                        <#if (reviews?? && reviews?has_content)>
                            ${averageRating!"--"}/5
                        <#else>
                            No Reviews Yet
                        </#if>
                    </div>
                    <div class="provider-stat-label">Average Rating</div>
                </div>

            </div>
        </section>

        <!-- Manage Meals -->
        <section class="provider-dashboard-section">

            <h2 class="provider-section-title">Manage Your Meals</h2>

            <p>Add and manage the meals in your provider catalog.</p>

            <a href="/provider/${chef.id}/meals"
               class="btn btn-primary">
                View My Meals
            </a>

            <a href="/provider/${chef.id}/meals/new"
               class="btn btn-outline">
                Add a Meal
            </a>

        </section>

        <!-- Meal Catalog -->
        <section class="provider-dashboard-section provider-light-section">

            <h2 class="provider-section-title">Meals in Your Catalog</h2>

            <#if (meals?? && meals?has_content)>

                <div class="provider-meal-grid">

                    <#list meals as meal>

                        <div class="provider-meal-card">

                            <#assign mealName = meal.name?lower_case>

                            <#if mealName?contains("chicken")>
                                <img src="/images/Chicken.jpg"
                                     class="provider-meal-image"
                                     alt="${meal.name}">

                            <#elseif mealName?contains("mac")>
                                <img src="/images/mac.webp"
                                     class="provider-meal-image"
                                     alt="${meal.name}">

                            <#elseif mealName?contains("bbq")>
                                <img src="/images/BBQ.webp"
                                     class="provider-meal-image"
                                     alt="${meal.name}">

                            <#else>
                                <div class="provider-meal-placeholder">
                                    ${meal.name}
                                </div>
                            </#if>

                            <div class="provider-meal-content">

                                <h3>${meal.name}</h3>

                                <p>
                                    ${meal.description!"No description available."}
                                </p>

                                <div class="provider-meal-nutrition">
                                    <strong>Calories:</strong> ${meal.calories!"N/A"}
                                    <br>
                                    <strong>Protein:</strong> ${meal.protein!"N/A"}g
                                    <br>
                                    <strong>Carbohydrates:</strong> ${meal.carbohydrates!"N/A"}g
                                    <br>
                                    <strong>Fat:</strong> ${meal.fat!"N/A"}g
                                </div>

                                <a href="/provider/meals/${meal.id}"
                                   class="btn btn-primary">
                                    View Meal Details
                                </a>

                            </div>
                        </div>

                    </#list>

                </div>

            <#else>

                <div class="provider-empty-state">
                    <h3>No Meals Yet</h3>
                    <p>You haven't added any meals to your catalog.</p>

                    <a href="/provider/${chef.id}/meals/new"
                       class="btn btn-primary">
                        Add Your First Meal
                    </a>
                </div>

            </#if>

        </section>

        <!-- Quick Actions -->
        <section class="provider-dashboard-section">

            <h2 class="provider-section-title">Quick Actions</h2>

            <div class="provider-actions-grid">

                <a href="/provider/${chef.id}/meals/new"
                   class="provider-action-button">
                    <span class="provider-action-icon">+</span>
                    <span class="provider-action-title">Add a Meal</span>
                    <span class="provider-action-description">
                        Add a new meal to your catalog.
                    </span>
                </a>

                <a href="/provider/${chef.id}/meals"
                   class="provider-action-button">
                    <span class="provider-action-icon">&#9776;</span>
                    <span class="provider-action-title">Manage Meals</span>
                    <span class="provider-action-description">
                        View and manage your existing meals.
                    </span>
                </a>

                <a href="#customer-reviews"
                   class="provider-action-button">
                    <span class="provider-action-icon">&#9733;</span>
                    <span class="provider-action-title">View Customer Reviews</span>
                    <span class="provider-action-description">
                        See what customers are saying about your meals.
                    </span>
                </a>

            </div>

        </section>

        <!-- Customer Reviews -->
        <section id="customer-reviews"
                 class="provider-dashboard-section provider-light-section">

            <h2 class="provider-section-title">Recent Customer Reviews</h2>

            <#if (reviews?? && reviews?has_content)>

                <#list reviews as review>

                    <div class="provider-review-card">

                        <h3>
                            <#if review.consumer??>
                                ${review.consumer.name!"Customer"}
                            <#else>
                                Customer
                            </#if>
                        </h3>

                        <div class="provider-review-rating">
                            <#list 1..review.rating as star>★</#list><#if review.rating < 5><#list 1..(5-review.rating) as star>☆</#list></#if>
                            (${review.rating}/5)
                        </div>

                        <p>
                            "${review.comment!"No written comment was provided."}"
                        </p>

                    </div>

                </#list>

            <#else>

                <div class="provider-empty-state">
                    <p>You haven't received any customer reviews yet.</p>
                </div>

            </#if>

        </section>

    </main>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 MealPrep Match. All rights reserved.</p>
    </footer>

</div>

</body>
</html>
