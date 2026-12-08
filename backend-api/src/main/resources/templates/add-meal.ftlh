<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add a Meal - MealPrep Match</title>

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
        <section class="provider-welcome provider-add-meal-welcome">
            <h1>Add a New Meal</h1>
            <p>Enter the details of the meal you want to add to your catalog.</p>
        </section>

        <!-- Add Meal Form -->
        <section class="provider-add-meal-section">

            <div class="provider-add-meal-card">

                <h2>Meal Information</h2>

                <form action="/provider/${chef.id}/meals" method="post">

                    <div class="provider-form-group">
                        <label for="name">Meal Name</label>
                        <input type="text"
                               id="name"
                               name="name"
                               placeholder="Enter meal name"
                               required>
                    </div>

                    <div class="provider-form-group">
                        <label for="description">Description</label>
                        <textarea id="description"
                                  name="description"
                                  rows="4"
                                  placeholder="Describe your meal and its ingredients."></textarea>
                    </div>

                    <h3 class="provider-nutrition-heading">
                        Nutritional Information
                    </h3>

                    <p class="provider-nutrition-description">
                        Enter the nutritional information for one serving.
                    </p>

                    <div class="provider-nutrition-grid">

                        <div class="provider-form-group">
                            <label for="calories">Calories</label>
                            <input type="number"
                                   id="calories"
                                   name="calories"
                                   min="0"
                                   step="any"
                                   placeholder="e.g. 450"
                                   required>
                        </div>

                        <div class="provider-form-group">
                            <label for="carbohydrates">Carbohydrates (g)</label>
                            <input type="number"
                                   id="carbohydrates"
                                   name="carbohydrates"
                                   min="0"
                                   placeholder="e.g. 35"
                                   required>
                        </div>

                        <div class="provider-form-group">
                            <label for="protein">Protein (g)</label>
                            <input type="number"
                                   id="protein"
                                   name="protein"
                                   min="0"
                                   placeholder="e.g. 30"
                                   required>
                        </div>

                        <div class="provider-form-group">
                            <label for="fat">Fat (g)</label>
                            <input type="number"
                                   id="fat"
                                   name="fat"
                                   min="0"
                                   placeholder="e.g. 15"
                                   required>
                        </div>

                    </div>

                    <fieldset class="provider-tag-fieldset">
                        <legend>Diet Tags</legend>
                        <p>Select all diets this meal fits.</p>

                        <div class="provider-tag-grid">
                            <#list dietTagOptions as tag>
                                <label class="provider-tag-option">
                                    <input type="checkbox" name="dietTags" value="${tag.name()}">
                                    ${tag.displayName}
                                </label>
                            </#list>
                        </div>
                    </fieldset>

                    <fieldset class="provider-tag-fieldset">
                        <legend>Contains (Allergens and Restricted Ingredients)</legend>
                        <p>Select everything this meal contains.</p>

                        <div class="provider-tag-grid">
                            <#list blacklistTagOptions as tag>
                                <label class="provider-tag-option">
                                    <input type="checkbox" name="blacklistTags" value="${tag.name()}">
                                    ${tag.displayName}
                                </label>
                            </#list>
                        </div>
                    </fieldset>

                    <div class="provider-add-meal-actions">

                        <button type="submit" class="provider-register-button">
                            Add Meal to Catalog
                        </button>

                        <a href="/provider/${chef.id}/meals"
                           class="provider-cancel-button">
                            Cancel
                        </a>

                    </div>

                </form>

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
