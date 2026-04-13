package dao;
import model.Question;
import java.sql.*;
import java.util.*;

public class QuestionDAO {

    public boolean addQuestion(Question q) {
        String sql = "INSERT INTO questions (paper_id,question_text,option_a,option_b,option_c,option_d,correct_option) VALUES (?,?,?,?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, q.getPaperId()); ps.setString(2, q.getQuestionText());
            ps.setString(3, q.getOptionA()); ps.setString(4, q.getOptionB());
            ps.setString(5, q.getOptionC()); ps.setString(6, q.getOptionD());
            ps.setString(7, q.getCorrectOption());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteQuestion(int id) {
        String sql = "DELETE FROM questions WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateQuestion(Question q) {
        String sql = "UPDATE questions SET question_text=?,option_a=?,option_b=?,option_c=?,option_d=?,correct_option=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, q.getQuestionText()); ps.setString(2, q.getOptionA());
            ps.setString(3, q.getOptionB()); ps.setString(4, q.getOptionC());
            ps.setString(5, q.getOptionD()); ps.setString(6, q.getCorrectOption());
            ps.setInt(7, q.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<Question> getQuestionsByPaper(int paperId) {
        List<Question> list = new ArrayList<>();
        String sql = "SELECT * FROM questions WHERE paper_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, paperId);
            ResultSet rs = ps.executeQuery();
            while (rs.next())
                list.add(new Question(rs.getInt("id"), rs.getInt("paper_id"),
                    rs.getString("question_text"), rs.getString("option_a"),
                    rs.getString("option_b"), rs.getString("option_c"),
                    rs.getString("option_d"), rs.getString("correct_option")));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Question getQuestionById(int id) {
        String sql = "SELECT * FROM questions WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next())
                return new Question(rs.getInt("id"), rs.getInt("paper_id"),
                    rs.getString("question_text"), rs.getString("option_a"),
                    rs.getString("option_b"), rs.getString("option_c"),
                    rs.getString("option_d"), rs.getString("correct_option"));
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
}