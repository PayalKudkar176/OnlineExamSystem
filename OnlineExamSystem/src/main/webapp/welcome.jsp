<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
if(session.getAttribute("email") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Dashboard | Examly</title>
 <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<header class="topbar">
    <a class="brand" href="welcome.jsp">
        <span class="brand-mark">E</span> EXAMLY
    </a>

    <nav class="top-links">
        <a href="welcome.jsp">Dashboard</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="page-shell">

    <section class="hero">
        <div class="eyebrow">STUDENT DASHBOARD</div>
        <h1>Ready to Challenge Yourself?</h1>
        <p>Welcome to your examination portal. Prepare yourself and test your Java programming knowledge.</p>

        <div class="hero-actions">
            <a href="startExam?examId=1" class="btn">Start Java Exam →</a>
            <a href="logout" class="btn btn-light">Logout</a>
        </div>
    </section>

    <div class="page-heading" style="margin-top:35px">
        <div class="eyebrow">AVAILABLE EXAMINATION</div>
        <h1>Your Next Challenge</h1>
        <p>Select your examination when you are ready.</p>
    </div>

    <div class="grid grid-2">

        <div class="card action-card">
            <div class="action-icon">⌘</div>
            <span class="badge">AVAILABLE</span>
            <h3 style="margin-top:15px">Java Programming</h3>
            <p>Test your knowledge of Java basics, programming concepts and fundamentals.</p>
            <a href="startExam?examId=1" class="btn">Start Examination →</a>
        </div>

        <div class="stat-card">
            <div class="eyebrow">EXAM INSTRUCTIONS</div>
            <h3>Before You Begin</h3>
            <p>1. Read every question carefully.</p>
            <p>2. Select one correct option.</p>
            <p>3. Answer all questions before submitting.</p>
            <p>4. Your result will be displayed after submission.</p>
        </div>

    </div>

</main>

<div class="footer-note">EXAMLY · Student Portal</div>

</body>
</html>