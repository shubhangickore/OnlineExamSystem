package dao;
import model.Paper;
import java.sql.*;
import java.util.*;

public class PaperDAO {

    public boolean addPaper(Paper p) {
        String sql = "INSERT INTO papers (title, description, duration_per_question) VALUES (?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getTitle()); ps.setString(2, p.getDescription());
            ps.setInt(3, p.getDurationPerQuestion());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deletePaper(int id) {
        String sql = "DELETE FROM papers WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id); return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updatePaper(Paper p) {
        String sql = "UPDATE papers SET title=?, description=?, duration_per_question=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getTitle()); ps.setString(2, p.getDescription());
            ps.setInt(3, p.getDurationPerQuestion()); ps.setInt(4, p.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<Paper> getAllPapers() {
        List<Paper> list = new ArrayList<>();
        String sql = "SELECT * FROM papers ORDER BY created_at DESC";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next())
                list.add(new Paper(rs.getInt("id"), rs.getString("title"),
                                   rs.getString("description"),
                                   rs.getInt("duration_per_question")));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Paper getPaperById(int id) {
        String sql = "SELECT * FROM papers WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next())
                return new Paper(rs.getInt("id"), rs.getString("title"),
                                 rs.getString("description"),
                                 rs.getInt("duration_per_question"));
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
}