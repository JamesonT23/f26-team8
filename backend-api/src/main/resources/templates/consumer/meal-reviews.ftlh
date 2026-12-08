<#assign pageTitle = "Reviews - MealPrep Match">
<#include "/shared/head.ftlh">
<#include "/shared/nav.ftlh">

<main>
    <#if message??><div class="alert alert-success">${message}</div></#if>
    <section class="provider-welcome">
        <h1>Reviews for ${meal.name}</h1>
    </section>

    <#if canReview!false>
        <div class="provider-register-card">
            <h2>Write a review</h2>
            <form method="post" action="/meals/${meal.id?c}/reviews">
                <div class="provider-form-group">
                    <label for="rating">Rating</label>
                    <select id="rating" name="rating" class="form-select" required>
                        <option value="">Choose a rating</option>
                        <#list 5..1 as n><option value="${n}">${n} out of 5</option></#list>
                    </select>
                </div>
                <div class="provider-form-group">
                    <label for="comment">Your experience</label>
                    <textarea id="comment" name="comment" maxlength="255" required></textarea>
                </div>
                <button type="submit" class="provider-register-button">Post review</button>
            </form>
        </div>
    <#else>
        <p class="text-center">You can review this meal after it has been delivered to you.</p>
    </#if>

    <section class="provider-dashboard-section">
        <#list reviews as review>
            <div class="provider-review-card">
                <div class="provider-review-rating">${review.rating!"-"} out of 5</div>
                <p>${review.comment!""}</p>
            </div>
        <#else>
            <div class="provider-empty-state"><h3>No reviews yet</h3></div>
        </#list>
    </section>
</main>
<footer>
    <p>&copy; 2026 MealPrep Match. All rights reserved.</p>
</footer>
</div>
</body>
</html>
