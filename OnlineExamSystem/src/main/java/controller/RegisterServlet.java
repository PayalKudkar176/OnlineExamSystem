package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.Student;
import dao.StudentDAO;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (name == null || email == null || password == null ||
            name.trim().isEmpty() || email.trim().isEmpty() || password.isEmpty()) {

            request.setAttribute("message", "Please fill all fields.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        Student s = new Student();

        s.setName(name);
        s.setEmail(email);
        s.setPassword(password);

        StudentDAO dao = new StudentDAO();

        boolean status = dao.registerStudent(s);

        if (status) {
            request.setAttribute("message", "Registration Successful!");
        } else {
            request.setAttribute("message", "Registration Failed! Email may already exist.");
        }

        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
}

