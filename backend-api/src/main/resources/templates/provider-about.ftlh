<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Me - MealPrep Match</title>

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
            </ul>
        </div>
    </nav>

    <main>

        <!-- Page Heading -->
        <section class="provider-welcome">
            <h1>About Me</h1>
            <p>Get to know your MealPrep Match chef profile.</p>
        </section>

        <!-- Chef Profile -->
        <section class="provider-about-section">

            <div class="provider-about-card">

                <div class="provider-about-header">

                    <h2>${chef.name}</h2>
                    <p>MealPrep Match Provider</p>
                </div>

                <div class="provider-about-content">

                    <div class="provider-about-information">
                        <h3>My Biography</h3>
                        <p>
                            ${chef.bio!"No biography has been added yet."}
                        </p>
                    </div>

                    <div class="provider-about-information">
                        <h3>Contact Information</h3>

                        <p>
                            <strong>Email:</strong>
                            ${chef.email!"Not provided"}
                        </p>

                        <p>
                            <strong>Phone:</strong>
                            ${chef.phoneNumber!"Not provided"}
                        </p>
                    </div>

                    <div class="provider-about-actions">

                        <a href="/provider/${chef.id}/dashboard"
                           class="btn btn-primary">
                            Back to Dashboard
                        </a>

                        <a href="/provider/${chef.id}/meals"
                           class="btn btn-outline">
                            View My Meals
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
