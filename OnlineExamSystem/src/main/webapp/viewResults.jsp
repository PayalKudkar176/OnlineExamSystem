<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
if(session.getAttribute("admin") == null) {
    response.sendRedirect("admin.jsp");
    return;
}

@SuppressWarnings("unchecked")
List<Map<String,Object>> results =
    (List<Map<String,Object>>)request.getAttribute("results");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Results | Examly</title>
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
        <a href="viewQuestions">Questions</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="page-shell">

    <div class="page-heading">
        <div class="eyebrow">PERFORMANCE REPORT</div>
        <h1>Student Results</h1>
        <p>Review examination marks and student performance.</p>
    </div>

    <%
    if(results != null && !results.isEmpty()) {
    %>

    <div class="table-wrap">

        <table>

            <thead>
                <tr>
                    <th>No.</th>
                    <th>Student Name</th>
                    <th>Email</th>
                    <th>Examination</th>
                    <th>Marks</th>
                </tr>
            </thead>

            <tbody>

                <%
                int i = 1;

                for(Map<String,Object> r : results) {
                %>

                <tr>
                    <td><%=i%></td>
                    <td><strong><%=r.get("name")%></strong></td>
                    <td><%=r.get("email")%></td>
                    <td><%=r.get("exam")%></td>
                    <td>
                        <span class="badge">
                            <%=r.get("marks")%> / <%=r.get("total")%>
                        </span>
                    </td>
                </tr>

                <%
                    i++;
                }
                %>

            </tbody>

        </table>

    </div>

    <%
    } else {
    %>

    <div class="panel empty-state">
        <div class="action-icon">▥</div>
        <h2>No Results Available</h2>
        <p>Student examination results will appear here.</p>
    </div>

    <%
    }
    %>

    <a href="adminDashboard.jsp" class="back-link">← Back to Dashboard</a>

</main>

</body>
</html>