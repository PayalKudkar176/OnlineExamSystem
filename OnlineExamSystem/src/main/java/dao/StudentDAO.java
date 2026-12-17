
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import util.DBConnection;
import model.Student;

public class StudentDAO {

    public boolean registerStudent(Student s) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO students(name,email,password) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getPassword());

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
                System.out.println("Student Registered Successfully!");
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            System.out.println("Registration Error:");
            e.printStackTrace();
        }

        return status;
    }

    public boolean loginStudent(String email, String password) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM students WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                status = true;
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            System.out.println(e);
        }

        return status;
    }

    public int getStudentId(String email) {

        int id = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT student_id FROM students WHERE email=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                id = rs.getInt("student_id");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            System.out.println(e);
        }

        return id;
    }
}
