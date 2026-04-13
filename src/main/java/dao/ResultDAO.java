package dao;
import model.Result;
import java.sql.*;
import java.util.*;

public class ResultDAO {

    public boolean saveResult(int studentId, int paperId, int score, int total) {
        String sql = "INSERT INTO results (student_id, paper_id, score, total) VALUES (?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, studentId); ps.setInt(2, paperId);
            ps.setInt(3, score); ps.setInt(4, total);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<Result> getAllResults() {
        List<Result> list = new ArrayList<>();
        String sql = "SELECT r.*, u.username, p.title FROM results r " +
                     "JOIN users u ON r.student_id=u.id " +
                     "JOIN papers p ON r.paper_id=p.id ORDER BY r.attempted_at DESC";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Result res = new Result();
                res.setId(rs.getInt("id"));
                res.setStudentId(rs.getInt("student_id"));
                res.setPaperId(rs.getInt("paper_id"));
                res.setScore(rs.getInt("score"));
                res.setTotal(rs.getInt("total"));
                res.setStudentName(rs.getString("username"));
                res.setPaperTitle(rs.getString("title"));
                res.setAttemptedAt(rs.getTimestamp("attempted_at"));
                list.add(res);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Result> getResultsByStudent(int studentId) {
        List<Result> list = new ArrayList<>();
        String sql = "SELECT r.*, p.title FROM results r " +
                     "JOIN papers p ON r.paper_id=p.id " +
                     "WHERE r.student_id=? ORDER BY r.attempted_at DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Result res = new Result();
                res.setScore(rs.getInt("score"));
                res.setTotal(rs.getInt("total"));
                res.setPaperTitle(rs.getString("title"));
                res.setAttemptedAt(rs.getTimestamp("attempted_at"));
                list.add(res);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean hasAttempted(int studentId, int paperId) {
        String sql = "SELECT id FROM results WHERE student_id=? AND paper_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, studentId); ps.setInt(2, paperId);
            return ps.executeQuery().next();
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
}