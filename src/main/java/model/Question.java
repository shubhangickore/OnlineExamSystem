package model;
public class Question {
    private int id, paperId;
    private String questionText, optionA, optionB, optionC, optionD, correctOption;

    public Question() {}
    public Question(int id, int paperId, String questionText,
                    String optionA, String optionB, String optionC,
                    String optionD, String correctOption) {
        this.id = id; this.paperId = paperId;
        this.questionText = questionText;
        this.optionA = optionA; this.optionB = optionB;
        this.optionC = optionC; this.optionD = optionD;
        this.correctOption = correctOption;
    }
    public int getId() { return id; }
    public int getPaperId() { return paperId; }
    public String getQuestionText() { return questionText; }
    public String getOptionA() { return optionA; }
    public String getOptionB() { return optionB; }
    public String getOptionC() { return optionC; }
    public String getOptionD() { return optionD; }
    public String getCorrectOption() { return correctOption; }
    public void setId(int id) { this.id = id; }
    public void setPaperId(int p) { this.paperId = p; }
    public void setQuestionText(String q) { this.questionText = q; }
    public void setOptionA(String a) { this.optionA = a; }
    public void setOptionB(String b) { this.optionB = b; }
    public void setOptionC(String c) { this.optionC = c; }
    public void setOptionD(String d) { this.optionD = d; }
    public void setCorrectOption(String c) { this.correctOption = c; }
}