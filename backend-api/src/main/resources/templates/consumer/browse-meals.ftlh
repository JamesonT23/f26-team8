<#assign pageTitle = "Browse meals - MealPrep Match">
<#include "/shared/head.ftlh">
<#include "/shared/nav.ftlh">

<main>
    <#if message??><div class="alert alert-success">${message}</div></#if>
    <section class="provider-welcome">
        <h1>Browse meals</h1>
        <p>Choose a diet to see the meals that fit it.</p>
    </section>

    <div class="provider-tag-list justify-content-center">
        <a href="/meals" class="btn ${selectedTag???then('btn-outline-dark', 'btn-dark')}">All</a>
        <#list dietTagOptions as tag>
            <a href="/meals?tag=${tag.name()}"
               class="btn ${(selectedTag?? && selectedTag == tag.name())?then('btn-dark', 'btn-outline-dark')}">${tag.displayName}</a>
        </#list>
    </div>

    <section class="provider-dashboard-section">
        <div class="provider-meal-grid">
            <#list meals as meal>
                <article class="provider-meal-card">
                    <div class="provider-meal-content">
                        <h3>${meal.name}</h3>
                        <p>${meal.description!""}</p>
                        <p>${meal.calories!"-"} calories, ${meal.protein!"-"} g protein, ${meal.carbohydrates!"-"} g carbs, ${meal.fat!"-"} g fat</p>
                        <div class="provider-tag-list mb-3">
                            <#list meal.dietTags as tag><span class="provider-tag">${tag.displayName}</span></#list>
                            <#list meal.blacklistTags as tag><span class="provider-allergen-tag">Contains ${tag.displayName}</span></#list>
                        </div>
                        <form method="post" action="/meal-plans/meals/${meal.id?c}">
                            <button type="submit" class="btn btn-dark">Add to my plan</button>
                        </form>
                        <a href="/meals/${meal.id?c}/reviews">Read reviews</a>
                    </div>
                </article>
            </#list>
        </div>
        <#if !meals?has_content>
            <div class="provider-empty-state"><h3>No meals found</h3><p>Try another diet.</p></div>
        </#if>
    </section>
</main>

<footer>
    <p>&copy; 2026 MealPrep Match. All rights reserved.</p>
</footer>
</div>
</body>
</html>
