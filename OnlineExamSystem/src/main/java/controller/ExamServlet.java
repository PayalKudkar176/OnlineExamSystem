
package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

import util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/startExam")
public class ExamServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int examId = Integer.parseInt(request.getParameter("examId"));

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM questions WHERE exam_id=?"
            );

            ps.setInt(1, examId);

            ResultSet rs = ps.executeQuery();

            List<Map<String, Object>> questions = new ArrayList<>();

            while (rs.next()) {
                Map<String, Object> q = new HashMap<>();

                q.put("id", rs.getInt("question_id"));
                q.put("question", rs.getString("question"));
                q.put("option1", rs.getString("option1"));
                q.put("option2", rs.getString("option2"));
                q.put("option3", rs.getString("option3"));
                q.put("option4", rs.getString("option4"));

                questions.add(q);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute("questions", questions);
            request.setAttribute("examId", examId);

            request.getRequestDispatcher("exam.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Unable to Start Exam!");
        }
    }
}
