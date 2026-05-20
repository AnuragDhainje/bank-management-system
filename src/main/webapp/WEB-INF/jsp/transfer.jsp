<%@ include file="layout/header.jsp" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<div class="container auth-wrapper">
    <div class="auth-card">
        <h2>Transfer Money</h2>
        <p style="text-align:center; color:var(--text-muted);">Current Balance: $<fmt:formatNumber value="${sessionScope.loggedInUser.balance}" pattern="#,##0.00"/></p>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <form action="/transaction/transfer" method="post">
            <div class="form-group">
                <label for="receiverAccount">Receiver Account Number</label>
                <input type="text" id="receiverAccount" name="receiverAccount" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="amount">Amount ($)</label>
                <input type="number" step="0.01" min="1" id="amount" name="amount" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Transfer</button>
        </form>
        <p style="text-align: center; margin-top: 1rem;">
            <a href="/dashboard">Back to Dashboard</a>
        </p>
    </div>
</div>

<%@ include file="layout/footer.jsp" %>
