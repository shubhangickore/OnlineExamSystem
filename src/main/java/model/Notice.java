package model;
import java.sql.Timestamp;
public class Notice {
    private int id;
    private String title, message;
    private Timestamp postedAt;

    public Notice() {}
    public int getId() { return id; }
    public String getTitle() { return title; }
    public String getMessage() { return message; }
    public Timestamp getPostedAt() { return postedAt; }
    public void setId(int id) { this.id = id; }
    public void setTitle(String t) { this.title = t; }
    public void setMessage(String m) { this.message = m; }
    public void setPostedAt(Timestamp t) { this.postedAt = t; }
}