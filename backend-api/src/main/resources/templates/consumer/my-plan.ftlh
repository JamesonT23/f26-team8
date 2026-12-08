<#assign pageTitle = "My plan - MealPrep Match">
<#include "/shared/head.ftlh">
<#include "/shared/nav.ftlh">

<main>
    <#if message??><div class="alert alert-success">${message}</div></#if>
    <section class="provider-welcome">
        <h1>This week’s meal plan</h1>
    </section>

    <section class="provider-dashboard-section">
        <#list planMeals as meal>
            <div class="provider-review-card">
                <h3>${meal.name}</h3>
                <p>${meal.description!""}</p>
                <a href="/meals/${meal.id?c}/reviews">Reviews</a>
            </div>
        <#else>
            <div class="provider-empty-state"><h3>Your plan is empty</h3><p>Add a meal to get started.</p></div>
        </#list>
        <a href="/meals" class="btn btn-dark">Add more meals</a>
    </section>
</main>

<footer>
    <p>&copy; 2026 MealPrep Match. All rights reserved.</p>
</footer>
</div>
</body>
</html>
