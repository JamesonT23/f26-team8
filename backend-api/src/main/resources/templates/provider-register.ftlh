<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register as a Chef - MealPrep Match</title>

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
                <li><a href="/login.html" class="btn btn-outline">Login</a></li>
            </ul>
        </div>
    </nav>

    <main>

        <!-- Registration Header -->
        <section class="provider-welcome provider-register-welcome">
            <h1>Become a MealPrep Match Provider</h1>
            <p>Create your chef profile and start sharing your meals with customers.</p>
        </section>

        <!-- Registration Form -->
        <section class="provider-register-section">

            <div class="provider-register-card">

                <h2>Create Your Provider Profile</h2>

                <p class="provider-register-description">
                    Tell customers a little about yourself and your cooking.
                </p>

                <#if errors?? && errors?has_content>
                    <div class="alert alert-danger">
                        Please correct the highlighted information and try again.
                    </div>
                </#if>

                <form action="/provider/register" method="post">

                    <div class="provider-form-group">
                        <label for="name">Full Name</label>
                        <input type="text"
                               id="name"
                               name="name"
                               value="${(chef.name)!''}"
                               placeholder="Enter your name"
                               required>
                    </div>

                    <div class="provider-form-group">
                        <label for="email">Email Address</label>
                        <input type="email"
                               id="email"
                               name="email"
                               value="${(chef.email)!''}"
                               placeholder="Enter your email"
                               required>
                    </div>

                    <div class="provider-form-group">
                        <label for="phoneNumber">Phone Number</label>
                        <input type="text"
                               id="phoneNumber"
                               name="phoneNumber"
                               value="${(chef.phoneNumber)!''}"
                               placeholder="Enter your phone number">
                    </div>

                    <div class="provider-form-group">
                        <label for="bio">About Me</label>
                        <textarea id="bio"
                                  name="bio"
                                  rows="5"
                                  placeholder="Tell customers about yourself, your cooking experience, and the meals you offer.">${(chef.bio)!''}</textarea>
                    </div>

                    <button type="submit" class="provider-register-button">
                        Create Provider Profile
                    </button>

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
