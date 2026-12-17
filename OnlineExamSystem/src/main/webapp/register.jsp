<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Registration | Examly</title>
   <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body class="auth-page">

<div class="auth-wrap">

    <div class="auth-brand"><span>E</span> EXAMLY</div>

    <div class="auth-card">

        <div class="form-title">
            <div class="eyebrow">GET STARTED</div>
            <h1>Create Account</h1>
            <p>Register yourself to start your examination.</p>
        </div>

        <form action="register" method="post">

            <div class="field">
                <label>Full Name</label>
                <input type="text" name="name" placeholder="Enter your full name" required>
            </div>

            <div class="field">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="Enter your email" required>
            </div>

            <div class="field">
                <label>Password</label>
                <input type="password" name="password" placeholder="Create password" required>
            </div>

            <button type="submit" class="full">Create Account →</button>

        </form>

        <%
        String message = (String)request.getAttribute("message");
        if(message != null) {
        %>
            <div class="alert"><%=message%></div>
        <%
        }
        %>

        <p class="form-footer">
            Already have an account?
            <a href="login.jsp">Login Here</a>
        </p>

    </div>

    <div class="footer-note">Your next achievement starts here.</div>

</div>

</body>
</html>