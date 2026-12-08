<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Meals - MealPrep Match</title>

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
                <li><a href="/provider/${chef.id}/meals">My Meals</a></li>
                <li><a href="/provider/${chef.id}/meals/new">Add a Meal</a></li>
                <li><a href="/login.html" class="btn btn-outline">Logout</a></li>
            </ul>
        </div>
    </nav>

    <main>

        <!-- Page Header -->
        <section class="provider-welcome">
            <h1>My Meal Catalog</h1>
            <p>Welcome, ${chef.name}!</p>

            <a href="/provider/${chef.id}/meals/new"
               class="btn btn-primary">
                + Add New Meal
            </a>
        </section>

        <!-- Meal Catalog -->
        <section class="provider-dashboard-section provider-light-section">

            <h2 class="provider-section-title">Your Meals</h2>

            <#if meals?has_content>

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
                                </div>

                                <a href="/provider/meals/${meal.id}"
                                   class="btn btn-primary">
                                    View Nutrition Details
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

    </main>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 MealPrep Match. All rights reserved.</p>
    </footer>

</div>

</body>
</html>
