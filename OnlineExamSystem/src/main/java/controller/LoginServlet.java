
package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.StudentDAO;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        StudentDAO dao = new StudentDAO();

        if (dao.loginStudent(email, password)) {

            int studentId = dao.getStudentId(email);

            HttpSession session = request.getSession();

            session.setAttribute("email", email);
            session.setAttribute("studentId", studentId);

            response.sendRedirect("welcome.jsp");

        } else {
            response.getWriter().println("Invalid Email or Password!");
        }
    }
}
