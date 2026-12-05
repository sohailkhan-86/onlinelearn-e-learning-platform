# OnlineLearn – E-Learning Website

OnlineLearn is a Java web application for an e-learning platform. It was built as a learning project using Java web technologies, JSP pages, JDBC, and MySQL.

## Technology stack

- Java 8 language level
- JavaServer Pages (JSP)
- Java Servlets
- JDBC
- MySQL 8.x
- Apache Tomcat 9
- HTML, CSS, JavaScript, and Bootstrap assets

## Project areas

The source includes pages and code for student registration and login, course information and management, instructor information and management, admin pages, placement information, contact submissions, and certificate-related workflows. Exact functionality depends on the configured database and local runtime.

## Repository structure

```text
OnlineLearn/
├── src/                         # Java source files
├── WebContent/                  # JSP pages, static assets, WEB-INF and libraries
│   └── WEB-INF/lib/              # MySQL Connector/J
├── database/
│   └── online_learn_schema.sql   # MySQL database schema
├── .classpath
├── .project
├── .gitignore
└── README.md
```

## Prerequisites

- Eclipse IDE for Enterprise Java and Web Developers
- JDK 8 or a compatible JDK configured for Java 8 source compatibility
- Apache Tomcat 9 configured in Eclipse
- MySQL 8.x

The project currently includes MySQL Connector/J 9.4.0 under `WebContent/WEB-INF/lib`.

## Setup and run

1. Clone or download this repository.
2. In Eclipse, select **File → Import → General → Existing Projects into Workspace**.
3. Select the extracted `OnlineLearn` folder and import the project.
4. Configure Apache Tomcat 9 in Eclipse and ensure the project targets that runtime.
5. Open MySQL Workbench and execute `database/online_learn_schema.sql`.
6. Configure database credentials as Tomcat JVM arguments (replace the example values):

   ```text
   -Donlinelearn.db.user=YOUR_MYSQL_USERNAME
   -Donlinelearn.db.password=YOUR_MYSQL_PASSWORD
   ```

   Alternatively, set the environment variables `ONLINELEARN_DB_USER` and `ONLINELEARN_DB_PASSWORD`. You may override the JDBC URL with `-Donlinelearn.db.url=YOUR_JDBC_URL` or `ONLINELEARN_DB_URL`.

7. Configure the admin password as a Tomcat JVM argument:

   ```text
   -Donlinelearn.admin.password=YOUR_ADMIN_PASSWORD
   ```

   The admin login email used by the current application is `admin@gmail.com`. No default admin password is included in the repository; set your own local password using the JVM property above.

8. Add the project to the Tomcat server and start it.
9. Open `http://localhost:8080/OnlineLearn/` (adjust the port if your Tomcat server uses a different one).

In Eclipse, JVM arguments can be set from the Tomcat server's **Open launch configuration → Arguments → VM arguments** section.

## Important security and project limitations

This repository represents a learning/demo project and is not production-ready. In particular:

- The current student registration and login flow stores and checks passwords as plain text. Do not use real or reused passwords with this application. A production version must use a suitable password-hashing approach and migrate the authentication flow.
- Some database operations and request handling are implemented directly in JSP pages. A future refactor should move these responsibilities into Servlets/controllers and service/DAO classes.
- Review file-upload validation, authorization checks, input validation, and error handling before deploying anywhere accessible to other people.
- Use a dedicated least-privilege MySQL account rather than a database root account.

## Notes

- `build/` and compiled `.class` files are intentionally excluded. Eclipse will regenerate build output.
- Do not commit real credentials, local environment files, database dumps containing personal data, or uploaded user files.

## Author

Sohail Khan
