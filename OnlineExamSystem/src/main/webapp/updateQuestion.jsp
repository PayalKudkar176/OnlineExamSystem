<%@ page import="java.sql.ResultSet" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
if(session.getAttribute("admin") == null) {
    response.sendRedirect("admin.jsp");
    return;
}

ResultSet q = (ResultSet)request.getAttribute("q");

if(q == null) {
    out.println("Question not found.");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Update Question | Examly</title>
   <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<header class="topbar">
    <a class="brand" href="adminDashboard.jsp">
        <span class="brand-mark">E</span> EXAMLY
    </a>

    <nav class="top-links">
        <a href="adminDashboard.jsp">Dashboard</a>
        <a href="viewQuestions">Questions</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="page-shell">

    <div class="page-heading">
        <div class="eyebrow">QUESTION MANAGEMENT</div>
        <h1>Update Question</h1>
        <p>Edit the question and save your changes.</p>
    </div>

    <div class="panel" style="max-width:750px;">

        <form action="updateQuestion" method="post">

            <input type="hidden" name="id" value="<%=q.getInt("question_id")%>">

            <div class="field">
                <label>Question</label>
                <textarea name="question" required><%=q.getString("question")%></textarea>
            </div>

            <div class="grid grid-2">

                <div class="field">
                    <label>Option 1</label>
                    <input type="text" name="option1" value="<%=q.getString("option1")%>" required>
                </div>

                <div class="field">
                    <label>Option 2</label>
                    <input type="text" name="option2" value="<%=q.getString("option2")%>" required>
                </div>

                <div class="field">
                    <label>Option 3</label>
                    <input type="text" name="option3" value="<%=q.getString("option3")%>" required>
                </div>

                <div class="field">
                    <label>Option 4</label>
                    <input type="text" name="option4" value="<%=q.getString("option4")%>" required>
                </div>

            </div>

            <div class="field">
                <label>Correct Option (1–4)</label>
                <input type="number" name="correctOption"
                       min="1" max="4"
                       value="<%=q.getInt("correct_option")%>" required>
            </div>

            <button type="submit">Update Question →</button>

            <a href="viewQuestions" class="btn btn-light">Cancel</a>

        </form>

    </div>

</main>

</body>
</html>