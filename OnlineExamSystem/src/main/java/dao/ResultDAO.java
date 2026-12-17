
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import util.DBConnection;

public class ResultDAO {

    public boolean saveResult(int studentId, int examId,
            int marks, int totalMarks) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO results(student_id,exam_id,marks,total_marks) "
                    + "VALUES(?,?,?,?) "
                    + "ON DUPLICATE KEY UPDATE marks=?, total_marks=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, studentId);
            ps.setInt(2, examId);
            ps.setInt(3, marks);
            ps.setInt(4, totalMarks);
            ps.setInt(5, marks);
            ps.setInt(6, totalMarks);

            if (ps.executeUpdate() > 0) {
                status = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public ResultSet viewResults() throws Exception {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT students.name, students.email, "
                + "exams.exam_name, results.marks, results.total_marks "
                + "FROM results "
                + "JOIN students ON results.student_id=students.student_id "
                + "JOIN exams ON results.exam_id=exams.exam_id";

        PreparedStatement ps = con.prepareStatement(sql);

        return ps.executeQuery();
    }
}
