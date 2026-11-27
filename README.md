# Digital Voting System — Java Servlets + JSP + MySQL

An advanced Java web application for secure digital voting, built as an Eclipse
Dynamic Web Project. Voters register, log in, cast exactly one vote, and watch
live animated results. Admins log in separately to add candidates and monitor turnout.

## Tech Stack
- **Backend:** Java Servlets (javax.servlet, Servlet 4.0 / Tomcat 9)
- **Frontend:** JSP + custom CSS (glassmorphism/gradient UI) + vanilla JS (interactive candidate selection, animated result bars, live auto-refresh)
- **Database:** MySQL (schema provided for MySQL Workbench)
- **Architecture:** DAO pattern (`DBConnection`), MVC-style separation (Servlets = controller, JSP = view, JDBC = model access)

## Project Structure
```
DigitalVotingSystem/
├── .project, .classpath, .settings/     ← Eclipse project metadata (import directly)
├── src/com/voting/
│   ├── dao/DBConnection.java            ← JDBC connection utility
│   ├── model/Voter.java, Candidate.java, Admin.java
│   └── servlet/
│       ├── RegisterServlet.java
│       ├── LoginServlet.java
│       ├── VoteServlet.java
│       ├── ResultServlet.java
│       ├── AdminLoginServlet.java
│       ├── AddCandidateServlet.java
│       └── LogoutServlet.java
├── WebContent/
│   ├── index.jsp, login.jsp, register.jsp, vote.jsp, results.jsp
│   ├── adminLogin.jsp, adminDashboard.jsp
│   ├── css/style.css                    ← full interactive UI styling
│   ├── js/script.js                     ← candidate selection, validation, animated bars
│   └── WEB-INF/
│       ├── web.xml
│       └── lib/                         ← put mysql-connector-j jar here
└── database/voting_system.sql           ← run this in MySQL Workbench first
```

## Setup Instructions

### 1. Database (MySQL Workbench)
1. Open MySQL Workbench, connect to your local server.
2. Open `database/voting_system.sql` and execute the whole script.
   This creates the `voting_system` database, tables (`voters`, `candidates`,
   `admin`, `votes_log`), and seeds one admin account plus 4 sample candidates.
3. Default admin login: **username:** `admin` **password:** `admin123`

### 2. Import into Eclipse
1. Eclipse → File → Import → **Existing Projects into Workspace** → select the
   `DigitalVotingSystem` folder. The `.project`/`.classpath` files make it
   import directly as a Dynamic Web Project — no manual project creation needed.
2. Make sure a **Tomcat 9** server runtime is registered (Window → Preferences →
   Server → Runtime Environments → Add). If you use a different Tomcat version,
   edit `.classpath` to match.

### 3. Add the MySQL connector
Download **mysql-connector-j** (8.x) from
`https://dev.mysql.com/downloads/connector/j/` and drop the `.jar` into
`WebContent/WEB-INF/lib/`. Right-click the jar in Eclipse → Build Path → Add to Build Path.

### 4. Configure DB credentials
Open `src/com/voting/dao/DBConnection.java` and set `DB_USER` / `DB_PASSWORD`
to match your MySQL Workbench login (default user is often `root`).

### 5. Run
Right-click the project → Run As → Run on Server (choose your Tomcat 9 server).
Visit `http://localhost:8080/DigitalVotingSystem/`

## Features
- **Voter registration** with unique voter ID + email validation, age check (18+)
- **Secure login** with session-based auth
- **One-vote enforcement** at both the UI and database transaction level (row lock via `has_voted` flag + atomic update)
- **Interactive voting UI** — click-to-select candidate cards, confirmation dialog before submit
- **Live results** with animated, auto-refreshing bar charts and turnout stats
- **Audit trail** — every vote is logged in `votes_log` with a timestamp
- **Admin panel** — separate login, add candidates on the fly, view real-time turnout table

## Possible Extensions (good "master-level" additions)
- Password hashing (BCrypt) instead of plain text
- Email OTP verification during registration
- Multiple concurrent elections (add an `elections` table + foreign keys)
- REST API layer (JAX-RS) for a React/Angular frontend instead of JSP
- Role-based access control with Spring Security if migrating to Spring Boot
