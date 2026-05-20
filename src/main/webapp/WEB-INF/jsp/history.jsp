<%@ include file="layout/header.jsp" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<div class="container">
    <h2 style="margin-bottom: 2rem;">Transaction History</h2>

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
                <c:when test="${empty transactions}">
                    <tr>
                        <td colspan="4" style="text-align:center;">No transactions found</td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="tx" items="${transactions}">
                        <tr>
                            <td>
                                <fmt:parseDate value="${tx.date}" pattern="yyyy-MM-dd'T'HH:mm:ss" var="parsedDate" type="both" />
                                <fmt:formatDate value="${parsedDate}" pattern="dd MMM yyyy HH:mm:ss"/>
                            </td>
                            <td>${tx.transactionType}</td>
                            <td style="color: ${tx.transactionType == 'DEPOSIT' || (tx.transactionType == 'TRANSFER' && tx.receiver.id == sessionScope.loggedInUser.id) ? 'var(--success)' : 'var(--danger)'}">
                                ${tx.transactionType == 'DEPOSIT' || (tx.transactionType == 'TRANSFER' && tx.receiver.id == sessionScope.loggedInUser.id) ? '+' : '-'}$<fmt:formatNumber value="${tx.amount}" pattern="#,##0.00"/>
                            </td>
                            <td>
                                <c:if test="${tx.transactionType == 'TRANSFER'}">
                                    <c:choose>
                                        <c:when test="${tx.sender.id == sessionScope.loggedInUser.id}">To: ${tx.receiver.accountNumber}</c:when>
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
    
    <p style="margin-top: 1.5rem;">
        <a href="/dashboard" class="btn btn-primary">Back to Dashboard</a>
    </p>
</div>

<%@ include file="layout/footer.jsp" %>
