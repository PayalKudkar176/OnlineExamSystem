
package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewResults")
public class ViewResultsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("admin") == null) {
            response.sendRedirect("admin.jsp");
            return;
        }

        List<Map<String, Object>> results = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT s.name, s.email, e.exam_name, r.marks, r.total_marks "
                       + "FROM results r "
                       + "JOIN students s ON r.student_id = s.student_id "
                       + "JOIN exams e ON r.exam_id = e.exam_id";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Map<String, Object> r = new HashMap<>();

                r.put("name", rs.getString("name"));
                r.put("email", rs.getString("email"));
                r.put("exam", rs.getString("exam_name"));
                r.put("marks", rs.getInt("marks"));
                r.put("total", rs.getInt("total_marks"));

                results.add(r);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute("results", results);

            request.getRequestDispatcher("viewResults.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Unable to View Results!");
        }
    }
}
