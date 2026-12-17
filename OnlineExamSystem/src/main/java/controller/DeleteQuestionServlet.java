
package controller;

import java.io.IOException;
import dao.QuestionDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteQuestion")
public class DeleteQuestionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("admin") == null) {
            response.sendRedirect("admin.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            QuestionDAO dao = new QuestionDAO();
            dao.deleteQuestion(id);

            response.sendRedirect("viewQuestions");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Unable to Delete Question!");
        }
    }
}
