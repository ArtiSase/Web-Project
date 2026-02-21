<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Users</title>

<style>
    body {
        margin: 0;
        font-family: Arial, Helvetica, sans-serif;
        background: #f4f6f8;
    }

    /* ===== NAVBAR ===== */
    .navbar {
        background: #2c3e50;
        padding: 14px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .logo {
        color: white;
        font-size: 22px;
        font-weight: bold;
    }

    .nav-links a {
        color: white;
        text-decoration: none;
        margin-left: 20px;
        font-size: 16px;
        padding: 6px 12px;
        border-radius: 4px;
        transition: 0.3s;
    }

    .nav-links a:hover {
        background: #1abc9c;
    }

    /* ===== PAGE TITLE ===== */
    h2 {
        text-align: center;
        margin: 25px 0;
        color: #333;
    }

    /* ===== TABLE ===== */
    table {
        width: 90%;
        margin: auto;
        border-collapse: collapse;
        background: white;
        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }

    th, td {
        padding: 12px;
        border: 1px solid #ddd;
    }

    thead {
        background-color: #ffb6c1;
    }

    tbody {
        background-color: #e3f2fd;
    }

    th {
        font-weight: bold;
    }

    tr:hover {
        background-color: #d1ecf1;
    }
</style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">MyApp</div>
    <div class="nav-links">
        <a href="home.jsp">Home</a>
        <a href="register.jsp">Register</a>
        <a href="login.jsp">Login</a>
    </div>
</div>

<!-- PAGE TITLE -->
<h2>All Users</h2>

<!-- USERS TABLE -->
<table>
    <thead align="center">
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Password</th>
            <th>Gender</th>
            <th>City</th>
        </tr>
    </thead>

    <tbody align="center">
        <c:forEach var="user" items="${users}">
            <tr>
                <td>${user.name}</td>
                <td>${user.email}</td>
                <td>${user.password}</td>
                <td>${user.gender}</td>
                <td>${user.city}</td>
            </tr>
        </c:forEach>
    </tbody>
</table>

</body>
</html>
