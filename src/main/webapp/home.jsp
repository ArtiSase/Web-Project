<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: #eef2f5;
    }

    /* ===== NAVBAR ===== */
    .navbar {
        background: linear-gradient(90deg, #2c3e50, #34495e);
        padding: 15px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 2px 8px rgba(0,0,0,0.2);
    }

    .logo {
        color: #fff;
        font-size: 24px;
        font-weight: bold;
        letter-spacing: 1px;
    }

    .nav-links a {
        color: #fff;
        text-decoration: none;
        margin-left: 25px;
        font-size: 16px;
        padding: 8px 14px;
        border-radius: 6px;
        transition: 0.3s ease;
    }

    .nav-links a:hover {
        background: #1abc9c;
        color: #fff;
    }

    /* ===== HEADING ===== */
    h1 {
        color: #fff;
        font-size: 42px;
        text-align: center;
        background: #111;
        margin: 0;
        padding: 20px;
        letter-spacing: 1px;
    }

    /* ===== CENTER BOX ===== */
    .box {
        width: 480px;
        padding: 40px;
        margin: 60px auto;
        text-align: center;
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    }

    .box a {
        display: block;
        font-size: 22px;
        text-decoration: none;
        color: #fff;
        padding: 14px;
        font-weight: 600;
        border-radius: 8px;
        margin: 15px 0;
        transition: 0.3s ease;
    }

    .login-btn {
        background: #3498db;
    }

    .register-btn {
        background: #e67e22;
    }

    .all-users-btn {
        background: #000;
        color: red;
    }

    .box a:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 18px rgba(0,0,0,0.25);
        opacity: 0.95;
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

    <!-- HEADING -->
    <h1>Welcome to My First Web App 🚀</h1>

    <!-- CONTENT -->
    <div class="box">
        <a href="login.jsp" class="login-btn">Login</a>
        <a href="register.jsp" class="register-btn">Register</a>
        <a href="all-users" class="all-users-btn">Get All Users</a>
    </div>

</body>
</html>
