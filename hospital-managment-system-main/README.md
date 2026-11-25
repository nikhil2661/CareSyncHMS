# CareSync - Hospital Management System

A full-stack Hospital Management System with a React + Vite frontend and a Java Spring Boot REST backend using JDBC. It supports patient, doctor, appointment, medical-record, billing, and dashboard workflows.

## Technology
- Frontend: React 18, Vite, Tailwind CSS, Lucide React
- Backend: Java 21, Spring Boot 3.3.4, JDBC
- Database: MySQL (with SQLite fallback configured in the backend)

## Prerequisites
- Node.js LTS (includes npm)
- Java JDK 21
- Maven 3.9+ (or Maven available through your IDE)
- MySQL Server, if you want to use MySQL rather than the configured SQLite fallback

Check installations:
```bash
node --version
npm --version
java -version
mvn --version
```

## Run the frontend
Open a terminal in the `frontend` folder:
```bash
npm install
npm run dev
```
Then open **http://localhost:5173**.

On Windows, you can also double-click `run-frontend.bat` in the project root. It checks for Node.js/npm, installs dependencies if needed, and starts Vite.

## Run the backend
Open a second terminal in the `backend` folder:
```bash
mvn spring-boot:run
```
The API is expected at **http://localhost:8080**. The frontend's Vite development server proxies `/api` requests to this backend.

On Windows, `run-backend.bat` can be used if Maven is available in your PATH.

## Run both on Windows
After Node.js, Java, and Maven are installed, double-click `start-all.bat`. If the backend does not start, launch it manually using the backend instructions above and check the terminal error.

## Database configuration
Edit:
`backend/src/main/resources/application.properties`

Current settings:
```properties
server.port=8080
hospital.db.type=mysql
hospital.db.mysql.url=jdbc:mysql://localhost:3306/hospital_db?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
hospital.db.mysql.user=root
hospital.db.mysql.password=${HOSPITAL_DB_MYSQL_PASSWORD:}
hospital.db.sqlite.url=jdbc:sqlite:hospital.db
```

Set `HOSPITAL_DB_MYSQL_PASSWORD` in your environment to your local MySQL password before starting the backend. The password is intentionally not stored in this repository. If MySQL credentials are not configured, the backend falls back to SQLite.

## Frontend API configuration
The frontend calls relative `/api` endpoints. During local development, Vite forwards these requests to `http://localhost:8080`. To use another backend host, set `VITE_API_PROXY_TARGET` before starting Vite.

The Vite base path defaults to `/` for local development. For deployment under a subdirectory, set `VITE_BASE_PATH` to that deployment path.

## Common frontend troubleshooting
- `npm is not recognized`: install Node.js LTS, then close and reopen the terminal.
- `vite is not recognized`: run `npm install` from inside `frontend`.
- Port 5173 is already in use: stop the other Vite process, then retry.
- API/network errors in the UI: make sure the backend is running on port 8080 and check the backend terminal.
- Blank page: open browser Developer Tools (F12), check the Console tab, and share the exact error text.

## Project structure
```text
.
├── backend/                 # Spring Boot + JDBC API
├── frontend/                # React + Vite UI
├── database_schema.sql
├── run-backend.bat
├── run-frontend.bat
├── start-all.bat
└── README.md
```
