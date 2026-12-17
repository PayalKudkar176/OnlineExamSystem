<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
if(session.getAttribute("email") == null) {
    response.sendRedirect("login.jsp");
    return;
}

Integer marks = (Integer)request.getAttribute("marks");
Integer total = (Integer)request.getAttribute("total");

int percent = 0;

if(marks != null && total != null && total > 0) {
    percent = (marks * 100) / total;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Examination Result | Examly</title>
   <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<header class="topbar">
    <a class="brand" href="welcome.jsp">
        <span class="brand-mark">E</span> EXAMLY
    </a>
    <nav class="top-links">
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="page-shell">

    <div class="panel" style="max-width:700px;margin:30px auto;">

        <% if(marks != null && total != null) { %>

        <section class="result-hero">

            <div class="eyebrow">EXAMINATION COMPLETED</div>

            <h1>Your Result is Ready!</h1>

            <p>You have successfully submitted your examination.</p>

            <div class="score-circle">
                <strong><%=marks%>/<%=total%></strong>
                <span>MARKS OBTAINED</span>
            </div>

            <h2><%=percent%>% Score</h2>

            <p>
                <% if(percent >= 80) { %>
                    Excellent work! Keep it up.
                <% } else if(percent >= 50) { %>
                    Good effort! Keep practising.
                <% } else { %>
                    Keep learning and try to improve.
                <% } %>
            </p>

        </section>

        <div class="grid grid-2" style="margin-top:22px;">

            <div class="stat-card">
                <div class="stat-label">MARKS OBTAINED</div>
                <div class="stat-value"><%=marks%></div>
            </div>

            <div class="stat-card">
                <div class="stat-label">TOTAL MARKS</div>
                <div class="stat-value"><%=total%></div>
            </div>

        </div>

        <% } else { %>

        <div class="empty-state">
            <div class="action-icon">!</div>
            <h2>Result Not Available</h2>
            <p>Please complete your examination first.</p>
        </div>

        <% } %>

        <div style="text-align:center;margin-top:25px;">
            <a href="welcome.jsp" class="btn">Back to Dashboard</a>
            <a href="logout" class="btn btn-light">Logout</a>
        </div>

    </div>

</main>

</body>
</html>