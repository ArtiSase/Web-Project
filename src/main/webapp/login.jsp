<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
    body {
        margin: 0;
        font-family: Arial, Helvetica, sans-serif;
        background: linear-gradient(135deg, #667eea, #764ba2);
        min-height: 100vh;
    }

    /* ===== Navbar ===== */
    .navbar {
        background: #2c3e50;
        padding: 12px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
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

    /* ===== Login Container ===== */
    .login-container {
        display: flex;
        justify-content: center;
        align-items: center;
        height: calc(100vh - 60px);
    }

    .login-box {
        background: #ffffff;
        padding: 30px 35px;
        border-radius: 10px;
        width: 320px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    }

    .login-box h2 {
        text-align: center;
        margin-bottom: 15px;
        color: #333;
    }

    .login-box h3 {
        text-align: center;
        margin-bottom: 15px;
    }

    .login-box input[type="email"],
    .login-box input[type="password"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
    }

    .login-box input[type="email"]:focus,
    .login-box input[type="password"]:focus {
        border-color: #667eea;
        outline: none;
    }

    .login-box input[type="submit"] {
        width: 100%;
        padding: 10px;
        background: #667eea;
        border: none;
        color: white;
        font-size: 16px;
        border-radius: 5px;
        cursor: pointer;
        transition: background 0.3s;
    }

 .register-link a:hover {
        background: #1abc9c;
    }
    .login-box input[type="submit"]:hover {
        background: #5a67d8;
    }
    
    .register-link {
        text-align: center;
        margin-bottom: 15px;
    }

    .register-link a {
        text-decoration: none;
        background: #2c3e50;
        color: #fff;
        padding: 6px 14px;
        border-radius: 5px;
        font-size: 14px;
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

    <!-- Login Section -->
    <div class="login-container">
        <div class="login-box">
            <h2>Login</h2>
             <div class="register-link">
             <a href="register.jsp">New User ? Please register First</a>
        </div>
            
            <h3 style="color:red;font-weight:bold">${msg}</h3>

            <form action="do-login" method="post">
                <input type="email" placeholder="Enter Email" name="email" required>
                <input type="password" placeholder="Enter Password" name="password" required>
                <input type="submit" value="Login">
            </form>
        </div>
    </div>

</body>
</html>
