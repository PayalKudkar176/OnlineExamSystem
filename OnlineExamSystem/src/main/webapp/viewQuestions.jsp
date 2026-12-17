<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
if(session.getAttribute("admin") == null) {
    response.sendRedirect("admin.jsp");
    return;
}

@SuppressWarnings("unchecked")
List<Map<String,Object>> questions =
    (List<Map<String,Object>>)request.getAttribute("questions");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Question Bank | Examly</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<header class="topbar">
    <a class="brand" href="adminDashboard.jsp">
        <span class="brand-mark">E</span> EXAMLY
    </a>

    <nav class="top-links">
        <a href="adminDashboard.jsp">Dashboard</a>
        <a href="addQuestion.jsp">Add Question</a>
        <a href="viewResults">Results</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="page-shell">

    <div class="page-heading">
        <div class="eyebrow">CONTENT MANAGEMENT</div>
        <h1>Question Bank</h1>
        <p>View and manage all examination questions.</p>
    </div>

    <div style="margin-bottom:20px;">
        <a href="addQuestion.jsp" class="btn">+ Add New Question</a>
    </div>

    <%
    if(questions != null && !questions.isEmpty()) {

        int i = 1;

        for(Map<String,Object> q : questions) {
    %>

    <section class="question-card">

        <div class="question-title">
            <div class="question-number"><%=i%></div>
            <h3><%=q.get("question")%></h3>
        </div>

        <div class="grid grid-2">

            <div class="stat-card">A. <%=q.get("option1")%></div>
            <div class="stat-card">B. <%=q.get("option2")%></div>
            <div class="stat-card">C. <%=q.get("option3")%></div>
            <div class="stat-card">D. <%=q.get("option4")%></div>

        </div>

        <p>
            <span class="badge">Correct Option: <%=q.get("correct")%></span>
        </p>

        <div class="actions">
            <a href="updateQuestion?id=<%=q.get("id")%>" class="btn">Edit</a>

            <a href="deleteQuestion?id=<%=q.get("id")%>"
               class="btn btn-danger"
               onclick="return confirm('Do you want to delete this question?')">
               Delete
            </a>
        </div>

    </section>

    <%
            i++;
        }

    } else {
    %>

    <div class="panel empty-state">
        <div class="action-icon">?</div>
        <h2>No Questions Available</h2>
        <p>Add your first examination question.</p>
        <a href="addQuestion.jsp" class="btn">Add Question</a>
    </div>

    <%
    }
    %>

    <a href="adminDashboard.jsp" class="back-link">← Back to Dashboard</a>

</main>

</body>
</html>