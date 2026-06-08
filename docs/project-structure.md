# Project Structure

```text
OnlineComplaintManagementSystem/
  README.md
  docs/
    project-structure.md
  database/
    schema.sql
  src/
    main/
      java/
        com/ocms/
          controller/
          dao/
          model/
          util/
      webapp/
        index.jsp
        login.jsp
        register.jsp
        assets/
          css/style.css
          js/main.js
          images/
        WEB-INF/
          web.xml
          lib/
          views/
            user/
              dashboard.jsp
              submit-complaint.jsp
              track-complaint.jsp
            admin/
              dashboard.jsp
              complaints.jsp
```

## Folder Use

- `controller`: Java Servlets that receive requests and send responses.
- `dao`: Database classes for insert, update, delete, and fetch operations.
- `model`: Plain Java classes such as `User`, `Complaint`, `Organization`.
- `util`: Common helper classes like database connection and password hashing.
- `webapp`: Public web files that browser can access.
- `WEB-INF/views`: Protected JSP pages opened through servlets, not directly by browser.
- `assets/css`: Styling files.
- `assets/js`: Browser JavaScript files.
- `database`: SQL scripts for creating tables.

