<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<style>
    * {
        box-sizing: border-box;
        font-family: Arial, Helvetica, sans-serif;
    }

    body {
        margin: 0;
        background: linear-gradient(120deg, #89f7fe, #66a6ff);
        min-height: 100vh;
    }

    /* ===== NAVBAR ===== */
    .navbar {
        background: #2c3e50;
        padding: 15px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    .logo {
        color: #ffffff;
        font-size: 22px;
        font-weight: bold;
        text-decoration: none;
    }

    .nav-links a {
        color: #ffffff;
        text-decoration: none;
        margin-left: 20px;
        font-size: 16px;
        padding: 8px 14px;
        border-radius: 6px;
        transition: 0.3s;
    }

    .nav-links a:hover {
        background: #1abc9c;
    }

    /* ===== REGISTER FORM ===== */
    .page-center {
        display: flex;
        justify-content: center;
        align-items: center;
        height: calc(100vh - 75px);
    }

    .register-container {
        background: #ffffff;
        padding: 30px 40px;
        width: 360px;
        border-radius: 10px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
    }

    .register-container h2 {
        text-align: center;
        margin-bottom: 10px;
        color: #333;
    }

    .login-link {
        text-align: center;
        margin-bottom: 15px;
    }

    .login-link a {
        text-decoration: none;
        background: #2c3e50;
        color: #fff;
        padding: 6px 14px;
        border-radius: 5px;
        font-size: 14px;
    }

    .login-link a:hover {
        background: #1abc9c;
    }

    label {
        display: block;
        margin-top: 12px;
        font-weight: bold;
        color: #444;
    }

    input, select {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border-radius: 5px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    .gender {
        margin-top: 8px;
    }

    .gender input {
        width: auto;
        margin-right: 5px;
    }

    input[type="submit"] {
        margin-top: 20px;
        background-color: #66a6ff;
        border: none;
        color: white;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #4a90e2;
    }

    .success {
        color: green;
        text-align: center;
        margin-bottom: 10px;
        font-weight: bold;
    }
</style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <a href="index.jsp" class="logo">MyApplication</a>
    <div class="nav-links">
        <a href="home.jsp">Home</a>
        <a href="register.jsp">Register</a>
        <a href="login.jsp">Login</a>
    </div>
</div>

<!-- REGISTER FORM -->
<div class="page-center">
    <div class="register-container">

        <h2>Register</h2>

        <div class="login-link">
            <a href="login.jsp">Already have an account? Login</a>
        </div>

        <div class="success">${msg}</div>

        <form action="do-registration" method="post">
            <label>Name</label>
            <input type="text" name="name" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <label>City</label>
            <select name="city" required>
                <option value="">Select City</option>
                <option>Pune</option>
                <option>Mumbai</option>
                <option>Nagpur</option>
            </select>

            <label>Gender</label>
            <div class="gender">
                <input type="radio" name="gender" value="Male" required> Male
                <input type="radio" name="gender" value="Female"> Female
            </div>

            <input type="submit" value="Register">
        </form>

    </div>
</div>

</body>
</html>
