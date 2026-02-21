<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>

<style>
    body {
        margin: 0;
        font-family: Arial, Helvetica, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #9face6);
        min-height: 100vh;
    }

    /* ===== Navbar ===== */
    .navbar {
        background: #2c3e50;
        padding: 12px 30px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .logo {
        color: #ffffff;
        font-size: 20px;
        font-weight: bold;
    }

    .nav-links a {
        color: #ffffff;
        text-decoration: none;
        margin-left: 20px;
        font-size: 15px;
        padding: 6px 12px;
        border-radius: 4px;
        transition: background 0.3s;
    }

    .nav-links a:hover {
        background: #1abc9c;
    }

    /* ===== Profile Card ===== */
    .profile-container {
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 40px 0;
    }

    .profile-card {
        background: #ffffff;
        width: 380px;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 12px 25px rgba(0,0,0,0.2);
    }

    .profile-card h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }

    .detail {
        display: flex;
        justify-content: space-between;
        padding: 10px 0;
        border-bottom: 1px solid #eee;
        font-size: 15px;
    }

    .detail:last-child {
        border-bottom: none;
    }

    .label {
        font-weight: bold;
        color: #555;
    }

    .value {
        color: #333;
    }
</style>
</head>

<body>

    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">MyApp</div>
        <div class="nav-links">
            <a href="home.jsp">Home</a>
            <a href="register.jsp">Register</a>
            <a href="login.jsp">Login</a>
        </div>
    </div>

    <!-- Profile Section -->
    <div class="profile-container">
        <div class="profile-card">
            <h2>User Profile</h2>

            <div class="detail">
                <span class="label">Name</span>
                <span class="value">${user.name}</span>
            </div>

            <div class="detail">
                <span class="label">Email</span>
                <span class="value">${user.email}</span>
            </div>

            <div class="detail">
                <span class="label">Password</span>
                <span class="value">${user.password}</span>
            </div>

            <div class="detail">
                <span class="label">Gender</span>
                <span class="value">${user.gender}</span>
            </div>

            <div class="detail">
                <span class="label">City</span>
                <span class="value">${user.city}</span>
            </div>
        </div>
    </div>

</body>
</html>
