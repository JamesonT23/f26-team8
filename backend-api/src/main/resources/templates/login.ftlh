<#assign pageTitle = "Login - MealPrep Match">
<#include "/shared/head.ftlh">
<#include "/shared/nav.ftlh">

<section class="section">
    <div class="container">
        <h2 class="section-title text-center">Log in</h2>

        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">

                <#if RequestParameters.error??>
                    <div class="alert alert-danger">Invalid email or password.</div>
                </#if>

                <div class="card">
                    <div class="card-body">
                        <form method="post" action="/login">
                            <div class="form-group">
                                <label for="email">Email</label>
                                <input type="email" id="email" name="email" required autofocus>
                            </div>

                            <div class="form-group">
                                <label for="password">Password</label>
                                <input type="password" id="password" name="password" required>
                            </div>

                            <div class="mb-3">
                                <label class="me-3"><input type="radio" name="role" value="consumer" checked> Consumer</label>
                                <label><input type="radio" name="role" value="chef"> Chef</label>
                            </div>
                            
                            <button type="submit" class="btn btn-primary register-button">Log in</button>
                        </form>

                        <p class="login-text text-center">
                            Don't have an account? 
                            <a href="/ui/consumers/register">Register as consumer</a> or
                            <a href="/provider/register">Register as Chef</a>
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </div>
</section>

</body>
</html>