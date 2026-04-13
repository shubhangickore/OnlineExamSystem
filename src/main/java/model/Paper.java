package model;
public class Paper {
    private int id, durationPerQuestion;
    private String title, description;

    public Paper() {}
    public Paper(int id, String title, String description, int durationPerQuestion) {
        this.id = id; this.title = title;
        this.description = description;
        this.durationPerQuestion = durationPerQuestion;
    }
    public int getId() { return id; }
    public String getTitle() { return title; }
    public String getDescription() { return description; }
    public int getDurationPerQuestion() { return durationPerQuestion; }
    public void setId(int id) { this.id = id; }
    public void setTitle(String t) { this.title = t; }
    public void setDescription(String d) { this.description = d; }
    public void setDurationPerQuestion(int d) { this.durationPerQuestion = d; }
}