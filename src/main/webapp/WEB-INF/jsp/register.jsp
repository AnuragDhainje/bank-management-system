<%@ include file="layout/header.jsp" %>

<div class="container auth-wrapper">
    <div class="auth-card" style="max-width: 500px;">
        <h2>Create an Account</h2>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="/register" method="post">
            <div class="form-group">
                <label for="fullName">Full Name</label>
                <input type="text" id="fullName" name="fullName" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="phone">Phone Number</label>
                <input type="text" id="phone" name="phone" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="accountType">Account Type</label>
                <select id="accountType" name="accountType" class="form-control" required>
                    <option value="Savings">Savings Account</option>
                    <option value="Checking">Checking Account</option>
                </select>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" class="form-control" required minlength="6">
            </div>
            <button type="submit" class="btn btn-primary btn-block">Register</button>
        </form>
        <p style="text-align: center; margin-top: 1rem;">
            Already have an account? <a href="/login">Login here</a>
        </p>
    </div>
</div>

<%@ include file="layout/footer.jsp" %>
