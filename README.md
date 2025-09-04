# GYANANSHU : The Researcher Nexus

## Description

Gyananshu is a web-based institutional research management system designed to streamline  
the organization, tracking, and presentation of academic and research activities of faculty members.  
It provides a centralized repository to manage scholarly contributions including publications,  
patents, workshops, conferences, and FDPs. The platform enhances transparency, supports academic audits,  
and assists in administrative oversight.

## Technologies Used

- Java with Servlet API
- JSP (Java Server Pages)
- HTML, CSS, JavaScript
- MySQL Database
- NetBeans IDE
- Apache Tomcat Server

## Key Features

### For Faculty

- Create and update personal and academic profiles
- Add and manage multiple entries for:  
  • Publications  
  • Patents  
  • Workshops, Conferences, FDPs
- Upload and view supporting documents
- Search peers by department, name, or designation with advanced options
- Export data for personal use or institutional submission

### For Admin

- Manage faculty profiles (delete/view)
- Department-wise result filtering
- Moderate research entries for correctness
- Search functionality with exact and free-match modes
- Monitor and validate data across departments

## Database Tables

- faculty
- publications
- patents
- cwf
- admin

## Folder Structure

```gyananshu/
├── src/
│ └── servlets/
│ ├── EditFacultyServlet.java
│ ├── FacultySearchServlet.java
│ ├── ForgotPasswordServlet.java
│ └── AddPublicationServlet.java
├── WebContent/
│ ├── facultyprofile.jsp
│ ├── departmentResults.jsp
│ ├── login.jsp
│ ├── forgotpassword.jsp
│ └── assets/
│ └── css/
│ └── js/
├── database/
│ └── schema.sql
├── requirements.txt (optional for documentation)
└── README.txt
```


## How to Run Locally

1. Clone the repository:
   git clone https://github.com/yourusername/gyananshu.git

2. Open the project in NetBeans or your preferred Java IDE.

3. Configure your MySQL database:

   - Create a database named `gyananshu_java`
   - Run `schema.sql` to set up tables and sample data
   - Update DB credentials in `DBConnection.java` or equivalent

4. Deploy the project:

   - Run it using Apache Tomcat server

5. Access the application:
   http://localhost:8080/gyananshu

## Security Features

- User authentication with session management
- Forgot password with secure email-based reset link
- Role-based access for admin and faculty
- Data validation at both frontend and backend
- Secured database access using JDBC best practices

## Future Enhancements

- Integration with ORCID, Scopus, and Google Scholar APIs
- Analytics Dashboard for Research Metrics
- Notification system for research deadlines and achievements
