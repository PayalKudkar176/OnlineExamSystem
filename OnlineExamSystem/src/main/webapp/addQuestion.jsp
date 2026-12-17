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
    <title>Add Question | Examly</title>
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
        <h1>Add New Question</h1>
        <p>Create a multiple-choice question for your examination.</p>
    </div>

    <div class="panel" style="max-width:750px;">

        <form action="addQuestion" method="post">

            <div class="field">
                <label>Exam ID</label>
                <input type="number" name="examId" value="1" min="1" required>
            </div>

            <div class="field">
                <label>Question</label>
                <textarea name="question" placeholder="Enter your question..." required></textarea>
            </div>

            <div class="grid grid-2">

                <div class="field">
                    <label>Option 1</label>
                    <input type="text" name="option1" placeholder="Option 1" required>
                </div>

                <div class="field">
                    <label>Option 2</label>
                    <input type="text" name="option2" placeholder="Option 2" required>
                </div>

                <div class="field">
                    <label>Option 3</label>
                    <input type="text" name="option3" placeholder="Option 3" required>
                </div>

                <div class="field">
                    <label>Option 4</label>
                    <input type="text" name="option4" placeholder="Option 4" required>
                </div>

            </div>

            <div class="field">
                <label>Correct Option Number (1–4)</label>
                <input type="number" name="correctOption" min="1" max="4" required>
            </div>

            <button type="submit">Save Question →</button>

            <a href="adminDashboard.jsp" class="btn btn-light">Cancel</a>

        </form>

    </div>

</main>

</body>
</html>