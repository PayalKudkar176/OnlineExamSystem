# ExaMly – Online Examination System

ExaMly is a web-based Online Examination System developed using Java and web technologies. It allows students to register, log in, attend online MCQ examinations and view their results. Admins can manage questions and view student results.

## 🚀 Features

### 👨‍🎓 Student Module
- Student Registration
- Student Login
- Attend Online MCQ Exams
- Automatic Result Calculation
- View Exam Results

### 👨‍💻 Admin Module
- Admin Login
- Add Questions
- View Questions
- Update Questions
- Delete Questions
- View Student Results

## 🛠️ Technologies Used

- Java
- JSP (Java Server Pages)
- Servlets
- JDBC
- MySQL
- HTML
- CSS
- Bootstrap
- Apache Tomcat 11
- Eclipse IDE

## 🗄️ Database

Database Name: `online_exam`

Main Tables:
- students
- admin
- exams
- questions
- results

## ⚙️ How to Run the Project

1. Download or clone this repository.
2. Open Eclipse IDE.
3. Import the project into Eclipse.
4. Configure Apache Tomcat 11 Server.
5. Add the MySQL Connector/J library.
6. Create the `online_exam` database in MySQL Workbench.
7. Execute the SQL script (if included in the repository).
8. Update the database username and password in `DBConnection.java`.
9. Start MySQL and Tomcat Server.
10. Open the project using the browser URL below.

### 🌐 Project URL

`http://localhost:8080/OnlineExamSystem/login.jsp`

**Important:** After starting the Tomcat server, open the above URL in your browser. Do not open JSP files directly. The localhost URL works only on the computer where the project is running.

## 🔐 Sample Admin Login

- Username: `admin`
- Password: `admin123`

## 🎯 Project Objective

The objective of this project is to understand Java Web Application Development, JDBC connectivity, JSP, Servlets, MVC architecture, session management and MySQL database operations.

---

**Developed as an Academic Project.**
