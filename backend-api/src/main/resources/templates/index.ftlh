<#assign pageTitle = "Home - MealPrep Match">
<#include "/shared/head.ftlh">
<#include "/shared/nav.ftlh">

<main>
    <#if message??><div class="alert alert-success">${message}</div></#if>
    <section class="intro text-center">
        <h1>Meals that match how you eat</h1>
        <p>Pick a diet, add meals from local chefs to your weekly plan, and review what you try.</p>
        <#if loggedIn!false>
            <a href="/meals" class="btn btn-light">Browse meals</a>
        <#else>
            <div class="d-flex justify-content-center flex-wrap gap-3">
                <a href="/ui/consumers/register" class="btn btn-light">Register as consumer</a>
                <a href="/provider/register" class="btn btn-outline-light">Register as chef</a>
        </#if>
    </section>

    <section class="section text-center">
        <h2 class="section-title">How it works</h2>
        <div class="provider-actions-grid">
            <div><div class="step-number">1</div><h3>Choose a diet</h3><p>Filter meals by vegan, keto, high protein and more.</p></div>
            <div><div class="step-number">2</div><h3>Build your week</h3><p>Add the meals you like to your plan.</p></div>
            <div><div class="step-number">3</div><h3>Share a review</h3><p>After delivery, tell others what you thought.</p></div>
        </div>
    </section>
</main>

<footer><p>&copy; 2026 MealPrep Match. All rights reserved.</p></footer>

</div>
</body>
</html>
