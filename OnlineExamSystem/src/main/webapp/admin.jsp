<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Login | Examly</title>
   <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body class="auth-page">

<div class="auth-wrap">

    <div class="auth-brand"><span>E</span> EXAMLY</div>

    <div class="auth-card">

        <div class="form-title">
            <div class="eyebrow">ADMIN PORTAL</div>
            <h1>Admin Login</h1>
            <p>Login to manage the examination system.</p>
        </div>

        <form action="adminLogin" method="post">

            <div class="field">
                <label>Username</label>
                <input type="text" name="username" placeholder="Enter username" required>
            </div>

            <div class="field">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter password" required>
            </div>

            <button type="submit" class="full">Login as Admin →</button>

        </form>

        <p class="form-footer">
            <a href="login.jsp">Student Login</a>
        </p>

    </div>

</div>

</body>
</html>