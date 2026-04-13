package model;
import java.sql.Timestamp;
public class Result {
    private int id, studentId, paperId, score, total;
    private String studentName, paperTitle;
    private Timestamp attemptedAt;

    public Result() {}
    public int getId() { return id; }
    public int getStudentId() { return studentId; }
    public int getPaperId() { return paperId; }
    public int getScore() { return score; }
    public int getTotal() { return total; }
    public String getStudentName() { return studentName; }
    public String getPaperTitle() { return paperTitle; }
    public Timestamp getAttemptedAt() { return attemptedAt; }
    public void setId(int id) { this.id = id; }
    public void setStudentId(int s) { this.studentId = s; }
    public void setPaperId(int p) { this.paperId = p; }
    public void setScore(int s) { this.score = s; }
    public void setTotal(int t) { this.total = t; }
    public void setStudentName(String s) { this.studentName = s; }
    public void setPaperTitle(String p) { this.paperTitle = p; }
    public void setAttemptedAt(Timestamp t) { this.attemptedAt = t; }
}