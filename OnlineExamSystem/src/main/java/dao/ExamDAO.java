
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import util.DBConnection;

public class ExamDAO {

    public ResultSet getQuestions(int examId) throws Exception {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM questions WHERE exam_id=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, examId);

        return ps.executeQuery();
    }

    public int getTotalMarks(int examId) {

        int total = 0;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT total_marks FROM exams WHERE exam_id=?"
            );

            ps.setInt(1, examId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                total = rs.getInt("total_marks");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return total;
    }
}

