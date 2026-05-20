<%@ include file="layout/header.jsp" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<div class="container">
    <h2 style="margin-bottom: 2rem;">Welcome, ${user.fullName}</h2>

    <div class="dashboard-grid">
        <div class="stat-card">
            <h3>Account Balance</h3>
            <div class="value">$<fmt:formatNumber value="${user.balance}" pattern="#,##0.00"/></div>
        </div>
        <div class="stat-card">
            <h3>Account Number</h3>
            <div class="value" style="font-size: 1.5rem;">${user.accountNumber}</div>
        </div>
        <div class="stat-card">
            <h3>Account Type</h3>
            <div class="value" style="font-size: 1.5rem;">${user.accountType}</div>
        </div>
    </div>

    <h3 style="margin-bottom: 1rem;">Quick Actions</h3>
    <div class="action-grid" style="margin-bottom: 3rem;">
        <a href="/transaction/deposit" class="action-card">
            <h4 style="margin:0;">Deposit</h4>
        </a>
        <a href="/transaction/withdraw" class="action-card">
            <h4 style="margin:0;">Withdraw</h4>
        </a>
        <a href="/transaction/transfer" class="action-card">
            <h4 style="margin:0;">Transfer</h4>
        </a>
        <a href="/transaction/history" class="action-card">
            <h4 style="margin:0;">View History</h4>
        </a>
    </div>

    <h3 style="margin-bottom: 1rem;">Recent Transactions</h3>
    <table>
        <thead>
            <tr>
                <th>Date</th>
                <th>Type</th>
                <th>Amount</th>
                <th>Details</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty recentTransactions}">
                    <tr>
                        <td colspan="4" style="text-align:center;">No recent transactions</td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="tx" items="${recentTransactions}">
                        <tr>
                            <td><fmt:parseDate value="${tx.date}" pattern="yyyy-MM-dd'T'HH:mm:ss" var="parsedDate" type="both" />
                                <fmt:formatDate value="${parsedDate}" pattern="dd MMM yyyy HH:mm"/>
                            </td>
                            <td>${tx.transactionType}</td>
                            <td style="color: ${tx.transactionType == 'DEPOSIT' || (tx.transactionType == 'TRANSFER' && tx.receiver.id == user.id) ? 'var(--success)' : 'var(--danger)'}">
                                ${tx.transactionType == 'DEPOSIT' || (tx.transactionType == 'TRANSFER' && tx.receiver.id == user.id) ? '+' : '-'}$<fmt:formatNumber value="${tx.amount}" pattern="#,##0.00"/>
                            </td>
                            <td>
                                <c:if test="${tx.transactionType == 'TRANSFER'}">
                                    <c:choose>
                                        <c:when test="${tx.sender.id == user.id}">To: ${tx.receiver.accountNumber}</c:when>
                                        <c:otherwise>From: ${tx.sender.accountNumber}</c:otherwise>
                                    </c:choose>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<%@ include file="layout/footer.jsp" %>
