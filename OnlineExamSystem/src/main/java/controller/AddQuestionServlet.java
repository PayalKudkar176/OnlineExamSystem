
package controller;

import java.io.IOException;
import dao.QuestionDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addQuestion")
public class AddQuestionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("admin") == null) {
            response.sendRedirect("admin.jsp");
            return;
        }

        try {
            int examId = Integer.parseInt(request.getParameter("examId"));
            int correct = Integer.parseInt(request.getParameter("correctOption"));

            QuestionDAO dao = new QuestionDAO();

            boolean status = dao.addQuestion(
                examId,
                request.getParameter("question"),
                request.getParameter("option1"),
                request.getParameter("option2"),
                request.getParameter("option3"),
                request.getParameter("option4"),
                correct
            );

            if (status) {
                response.sendRedirect("viewQuestions");
            } else {
                response.getWriter().println("Question Not Added!");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Invalid Question Details!");
        }
    }
}
