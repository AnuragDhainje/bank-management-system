<%@ include file="layout/header.jsp" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<div class="container">
    <h2 style="margin-bottom: 2rem;">Admin Dashboard</h2>

    <div class="dashboard-grid">
        <div class="stat-card">
            <h3>Total Users</h3>
            <div class="value">${users.size()}</div>
        </div>
    </div>

    <h3 style="margin-bottom: 1rem;">All User Accounts</h3>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Account Number</th>
                <th>Type</th>
                <th>Balance</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty users}">
                    <tr>
                        <td colspan="7" style="text-align:center;">No users found</td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="u" items="${users}">
                        <c:if test="${u.role != 'ADMIN'}">
                            <tr>
                                <td>${u.id}</td>
                                <td>${u.fullName}</td>
                                <td>${u.email}</td>
                                <td>${u.phone}</td>
                                <td>${u.accountNumber}</td>
                                <td>${u.accountType}</td>
                                <td>$<fmt:formatNumber value="${u.balance}" pattern="#,##0.00"/></td>
                            </tr>
                        </c:if>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<%@ include file="layout/footer.jsp" %>
