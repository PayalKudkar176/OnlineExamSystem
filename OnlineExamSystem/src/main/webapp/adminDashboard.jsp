<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
if(session.getAttribute("admin") == null) {
    response.sendRedirect("admin.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard | Examly</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<header class="topbar">
    <a class="brand" href="adminDashboard.jsp">
        <span class="brand-mark">E</span> EXAMLY
    </a>

    <nav class="top-links">
        <a href="addQuestion.jsp">Add Question</a>
        <a href="viewQuestions">Questions</a>
        <a href="viewResults">Results</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="page-shell">

    <section class="hero">
        <div class="eyebrow">ADMINISTRATION PANEL</div>
        <h1>Welcome to your Dashboard!</h1>
        <p>Manage examinations, maintain your question bank and review student performance from one place.</p>

        <div class="hero-actions">
            <a href="addQuestion.jsp" class="btn">+ Add Question</a>
            <a href="viewResults" class="btn btn-light">View Results →</a>
        </div>
    </section>

    <div class="page-heading" style="margin-top:35px">
        <div class="eyebrow">OVERVIEW</div>
        <h1>Manage Your Portal</h1>
        <p>Choose an action to continue.</p>
    </div>

    <div class="grid grid-3">

        <div class="card action-card">
            <div class="action-icon">＋</div>
            <h3>Add Questions</h3>
            <p>Create new multiple-choice questions for your examination.</p>
            <a href="addQuestion.jsp" class="btn">Add Question →</a>
        </div>

        <div class="card action-card">
            <div class="action-icon">▤</div>
            <h3>Question Bank</h3>
            <p>View, edit and delete existing examination questions.</p>
            <a href="viewQuestions" class="btn">View Questions →</a>
        </div>

        <div class="card action-card">
            <div class="action-icon">▥</div>
            <h3>Student Results</h3>
            <p>Check examination marks and student performance.</p>
            <a href="viewResults" class="btn">View Results →</a>
        </div>

    </div>

</main>

<div class="footer-note">EXAMLY · Administrator Dashboard</div>

</body>
</html>