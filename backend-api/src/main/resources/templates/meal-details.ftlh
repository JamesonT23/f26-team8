<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${meal.name} - Meal Details</title>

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
                <li><a href="/provider/${meal.chef.id}/dashboard">Dashboard</a></li>
                <li><a href="/provider/${meal.chef.id}/meals">My Meals</a></li>
                <li><a href="/provider/${meal.chef.id}/meals/new">Add a Meal</a></li>
                <li><a href="/login.html" class="btn btn-outline">Logout</a></li>
            </ul>
        </div>
    </nav>

    <main>

        <!-- Meal Header -->
        <section class="provider-welcome provider-details-welcome">
            <h1>${meal.name}</h1>
            <p>Meal Information and Nutritional Details</p>
        </section>

        <!-- Meal Details -->
        <section class="provider-details-section">

            <div class="provider-details-card">

                <!-- Meal Image -->
                <#assign mealName = meal.name?lower_case>

                <#if mealName?contains("chicken")>
                    <img src="/images/Chicken.jpg"
                         class="provider-details-image"
                         alt="${meal.name}">

                <#elseif mealName?contains("mac")>
                    <img src="/images/mac.webp"
                         class="provider-details-image"
                         alt="${meal.name}">

                <#elseif mealName?contains("bbq")>
                    <img src="/images/BBQ.webp"
                         class="provider-details-image"
                         alt="${meal.name}">

                <#else>
                    <div class="provider-details-placeholder">
                        ${meal.name}
                    </div>
                </#if>

                <div class="provider-details-content">

                    <!-- Description -->
                    <section class="provider-details-block">
                        <h2>About This Meal</h2>

                        <p>
                            ${meal.description!"No description available."}
                        </p>
                    </section>

                    <!-- Nutrition -->
                    <section class="provider-details-block">
                        <h2>Nutritional Information</h2>

                        <div class="provider-nutrition-details-grid">

                            <div class="provider-nutrition-detail">
                                <span class="provider-nutrition-value">
                                    ${meal.calories!"Not available"}
                                </span>
                                <span class="provider-nutrition-label">Calories</span>
                            </div>

                            <div class="provider-nutrition-detail">
                                <span class="provider-nutrition-value">
                                    ${meal.carbohydrates!"Not available"}g
                                </span>
                                <span class="provider-nutrition-label">Carbohydrates</span>
                            </div>

                            <div class="provider-nutrition-detail">
                                <span class="provider-nutrition-value">
                                    ${meal.protein!"Not available"}g
                                </span>
                                <span class="provider-nutrition-label">Protein</span>
                            </div>

                            <div class="provider-nutrition-detail">
                                <span class="provider-nutrition-value">
                                    ${meal.fat!"Not available"}g
                                </span>
                                <span class="provider-nutrition-label">Fat</span>
                            </div>

                        </div>
                    </section>

                    <!-- Dietary Tags -->
                    <section class="provider-details-block">
                        <h2>Dietary Tags</h2>

                        <div class="provider-tag-list">
                            <#if meal.dietTags?? && meal.dietTags?has_content>
                                <#list meal.dietTags as tag>
                                    <span class="provider-tag">${tag}</span>
                                </#list>
                            <#else>
                                <p>No dietary tags listed.</p>
                            </#if>
                        </div>
                    </section>

                    <!-- Ingredient / Allergen Information -->
                    <section class="provider-details-block">
                        <h2>Ingredients / Allergen Information</h2>

                        <div class="provider-tag-list">
                            <#if meal.blacklistTags?? && meal.blacklistTags?has_content>
                                <#list meal.blacklistTags as tag>
                                    <span class="provider-allergen-tag">${tag}</span>
                                </#list>
                            <#else>
                                <p>No ingredient tags listed.</p>
                            </#if>
                        </div>
                    </section>

                    <!-- Back Button -->
                    <div class="provider-details-actions">
                        <a href="/provider/${meal.chef.id}/meals"
                           class="btn btn-primary">
                            Back to Meal Catalog
                        </a>
                    </div>

                </div>
            </div>

        </section>

    </main>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 MealPrep Match. All rights reserved.</p>
    </footer>

</div>

</body>
</html>
