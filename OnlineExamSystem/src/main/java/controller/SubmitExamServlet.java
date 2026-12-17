
package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/submitExam")
public class SubmitExamServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int examId = Integer.parseInt(request.getParameter("examId"));
            int studentId = (Integer) session.getAttribute("studentId");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT question_id, correct_option FROM questions WHERE exam_id=?"
            );

            ps.setInt(1, examId);

            ResultSet rs = ps.executeQuery();

            int marks = 0;
            int total = 0;

            while (rs.next()) {
                total++;

                int id = rs.getInt("question_id");
                String answer = request.getParameter("q" + id);

                if (answer != null &&
                    Integer.parseInt(answer) == rs.getInt("correct_option")) {
                    marks++;
                }
            }

            rs.close();
            ps.close();

            PreparedStatement save = con.prepareStatement(
                "INSERT INTO results(student_id,exam_id,marks,total_marks) VALUES(?,?,?,?) "
                + "ON DUPLICATE KEY UPDATE marks=?, total_marks=?"
            );

            save.setInt(1, studentId);
            save.setInt(2, examId);
            save.setInt(3, marks);
            save.setInt(4, total);
            save.setInt(5, marks);
            save.setInt(6, total);

            save.executeUpdate();

            save.close();
            con.close();

            request.setAttribute("marks", marks);
            request.setAttribute("total", total);

            request.getRequestDispatcher("result.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Exam Submission Failed!");
        }
    }
}
