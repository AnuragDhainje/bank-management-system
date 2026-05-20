<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Management System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<c:url value='/css/style.css' />">
</head>
<body>
    <nav class="navbar">
        <a href="<c:url value='${sessionScope.loggedInUser != null ? (sessionScope.loggedInUser.role == "ADMIN" ? "/admin/dashboard" : "/dashboard") : "/"}' />" class="navbar-brand">NexusBank</a>
        <ul class="nav-links">
            <c:choose>
                <c:when test="${not empty sessionScope.loggedInUser}">
                    <li><a href="<c:url value='/dashboard' />">Dashboard</a></li>
                    <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                        <li><a href="<c:url value='/admin/dashboard' />">Admin Area</a></li>
                    </c:if>
                    <li><a href="<c:url value='/logout' />" class="btn btn-primary" style="padding: 0.5rem 1rem;">Logout</a></li>
                </c:when>
                <c:otherwise>
                    <li><a href="<c:url value='/login' />">Login</a></li>
                    <li><a href="<c:url value='/register' />">Register</a></li>
                </c:otherwise>
            </c:choose>
        </ul>
    </nav>
