
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import util.DBConnection;

public class QuestionDAO {

    public boolean addQuestion(int examId, String question,
            String op1, String op2, String op3, String op4,
            int correctOption) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO questions(exam_id,question,option1,option2,option3,option4,correct_option) VALUES(?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, examId);
            ps.setString(2, question);
            ps.setString(3, op1);
            ps.setString(4, op2);
            ps.setString(5, op3);
            ps.setString(6, op4);
            ps.setInt(7, correctOption);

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

    public ResultSet viewQuestions() throws Exception {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM questions";

        PreparedStatement ps = con.prepareStatement(sql);

        return ps.executeQuery();
    }

    public boolean deleteQuestion(int id) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM questions WHERE question_id=?"
            );

            ps.setInt(1, id);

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

    public boolean updateQuestion(int id, String question,
            String op1, String op2, String op3, String op4,
            int correctOption) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE questions SET question=?,option1=?,option2=?,option3=?,option4=?,correct_option=? WHERE question_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, question);
            ps.setString(2, op1);
            ps.setString(3, op2);
            ps.setString(4, op3);
            ps.setString(5, op4);
            ps.setInt(6, correctOption);
            ps.setInt(7, id);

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
}
