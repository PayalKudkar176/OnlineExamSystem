<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
if(session.getAttribute("email") == null) {
    response.sendRedirect("login.jsp");
    return;
}

@SuppressWarnings("unchecked")
List<Map<String,Object>> questions =
    (List<Map<String,Object>>)request.getAttribute("questions");

Integer examId = (Integer)request.getAttribute("examId");

if(questions == null || examId == null) {
    out.println("Please start the exam again.");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Java Examination | Examly</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<header class="topbar">
    <a class="brand" href="welcome.jsp">
        <span class="brand-mark">E</span> EXAMLY
    </a>

    <nav class="top-links">
        <span class="badge">JAVA EXAMINATION</span>
        <a href="logout">Exit Exam</a>
    </nav>
</header>

<main class="page-shell">

    <div class="page-heading">
        <div class="eyebrow">ASSESSMENT IN PROGRESS</div>
        <h1>Java Programming Examination</h1>
        <p>Read each question carefully and select the correct answer.</p>
    </div>

    <div class="exam-meta">
        <div class="meta-item">Subject: <strong>Java</strong></div>
        <div class="meta-item">Total Questions: <strong><%=questions.size()%></strong></div>
        <div class="meta-item">Type: <strong>Multiple Choice</strong></div>
    </div>

    <div class="progress-wrap">
        <div class="progress-label">
            <span>YOUR PROGRESS</span>
            <span id="progressText">0 of <%=questions.size()%> answered</span>
        </div>

        <div class="progress-track">
            <div class="progress-fill" id="progressFill"></div>
        </div>
    </div>

    <form action="submitExam" method="post" id="examForm">

        <input type="hidden" name="examId" value="<%=examId%>">

        <%
        int i = 1;

        for(Map<String,Object> q : questions) {
        %>

        <section class="question-card">

            <div class="question-title">
                <div class="question-number"><%=i%></div>
                <h3><%=q.get("question")%></h3>
            </div>

            <div class="option-list">

                <label>
                    <input type="radio" name="q<%=q.get("id")%>" value="1" required>
                    <span><%=q.get("option1")%></span>
                </label>

                <label>
                    <input type="radio" name="q<%=q.get("id")%>" value="2">
                    <span><%=q.get("option2")%></span>
                </label>

                <label>
                    <input type="radio" name="q<%=q.get("id")%>" value="3">
                    <span><%=q.get("option3")%></span>
                </label>

                <label>
                    <input type="radio" name="q<%=q.get("id")%>" value="4">
                    <span><%=q.get("option4")%></span>
                </label>

            </div>

        </section>

        <%
            i++;
        }
        %>

        <button type="submit" class="exam-submit">
            Submit Examination →
        </button>

    </form>

</main>

<div class="footer-note">Review your answers before submitting.</div>

<script>

const examForm = document.getElementById("examForm");
const totalQuestions = <%=questions.size()%>;

function updateProgress() {

    const answered = new Set();

    examForm.querySelectorAll('input[type="radio"]:checked').forEach(function(input) {
        answered.add(input.name);
    });

    const count = answered.size;

    let percent = 0;

    if(totalQuestions > 0) {
        percent = Math.round((count / totalQuestions) * 100);
    }

    document.getElementById("progressFill").style.width = percent + "%";

    document.getElementById("progressText").textContent =
        count + " of " + totalQuestions + " answered";
}

examForm.addEventListener("change", updateProgress);

examForm.addEventListener("submit", function(event) {

    const answered = new Set();

    examForm.querySelectorAll('input[type="radio"]:checked').forEach(function(input) {
        answered.add(input.name);
    });

    if(answered.size !== totalQuestions) {
        event.preventDefault();
        alert("Please answer all questions.");
    }
    else if(!confirm("Are you sure you want to submit your exam?")) {
        event.preventDefault();
    }

});

</script>

</body>
</html>