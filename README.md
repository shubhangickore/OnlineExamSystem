# Online Examination System

A web-based Online Examination System built using Java Servlets, JSP, JDBC, and MySQL following MVC architecture.

## Features

### Admin
- Secure login
- Add, delete exam papers
- Add, delete, update questions per paper
- Post and delete notices for students
- View all student results with score and pass/fail status
- Change password

### Student
- Self-registration and login
- View available exam papers and notices on dashboard
- Attempt time-bound exams (30 seconds per question, auto-advances)
- Cannot attempt same exam twice
- View result immediately after submission (score, percentage, pass/fail)
- View full exam history
- Change password

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend | JSP, HTML, CSS |
| Backend | Java Servlets |
| Database | MySQL |
| Connectivity | JDBC |
| Architecture | MVC |
| Server | Apache Tomcat 10 |
| IDE | Eclipse IDE for Enterprise Java |

## Project Structure
```
OnlineExamSystem/
├── src/main/java/
│   ├── model/         → User, Paper, Question, Result, Notice
│   ├── dao/           → DBConnection, UserDAO, PaperDAO, QuestionDAO, ResultDAO, NoticeDAO
│   ├── controller/    → Servlets for login, register, exam, paper, question, notice
│   └── filter/        → AuthFilter (session protection)
├── src/main/webapp/
│   ├── admin/         → Admin JSP pages
│   ├── student/       → Student JSP pages
│   └── index.jsp      → Login and Register page
└── README.md
```

## Database Setup

1. Open MySQL Workbench
2. Run the SQL script provided in `database.sql`
3. This creates the `online_exam_db` database with all required tables

## How to Run

1. Clone this repository
2. Import as Dynamic Web Project in Eclipse
3. Add MySQL JDBC connector JAR to build path
4. Update `src/main/java/dao/DBConnection.java` with your MySQL password
5. Run the SQL script to set up the database
6. Run on Apache Tomcat 10 server
7. Open browser at `http://localhost:8080/OnlineExamSystem/`

## Default Admin Login

- Username: `admin`
- Password: `admin123`
