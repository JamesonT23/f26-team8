<nav>
    <div class="navbar">
        <a href="/" class="navbar-brand"><img src="/images/MealPrepMatch.png" width="150" height="150" alt="MealPrep Match"></a>
        <ul class="nav-links">
            <li><a href="/">Home</a></li>
            <#if loggedIn!false>
                <li><a href="/ui/consumers/profile">Your Dashboard</a></li>
                <li><a href="/meals">Browse meals</a></li>
                <li><a href="/meal-plans">My plan</a></li>
                <li>
                    <form method="post" action="/logout">
                        <button type="submit" class="btn btn-primary">Logout</button>
                    </form>
                </li>
            <#else>
                <li><a href="/login" class="btn btn-primary">Login</a></li>
            </#if>
        </ul>
    </div>
</nav>