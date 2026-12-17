<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Login | Examly</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body class="auth-page">

<div class="auth-wrap">

    <div class="auth-brand"><span>E</span> EXAMLY</div>

    <div class="auth-card">

        <div class="form-title">
            <div class="eyebrow">STUDENT PORTAL</div>
            <h1>Welcome Back!</h1>
            <p>Login to continue your examination journey.</p>
        </div>

        <form action="login" method="post">

            <div class="field">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="Enter your email" required>
            </div>

            <div class="field">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter password" required>
            </div>

            <button type="submit" class="full">Login to Account →</button>

        </form>

        <p class="form-footer">
            Don't have an account?
            <a href="register.jsp">Register Now</a>
        </p>

        <p class="form-footer">
            <a href="admin.jsp">Admin Login</a>
        </p>

    </div>

    <div class="footer-note">EXAMLY · Online Examination System</div>

</div>

</body>
</html>