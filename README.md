📚 Smart Home Management System
**Vision:** A centralized IoT web platform for remote home monitoring and automation.
Smart Home Management System is an IoT web platform that empowers users to remotely monitor, control, and automate their smart home devices. The system provides secure device management, real-time alerts, room-based organization, and a flexible rule-based automation engine to enhance home security and convenience.
---
## 🌟 1. Core Features
### 🏠 Home & Room Management
- **Organization:** Manage multiple properties (Homes) and organize them into specific rooms (Living Room, Bedroom, Kitchen, etc.).
- **Status Tracking:** Monitor the active status and maintain metadata for properties and rooms.
### 🔌 Device Control & Monitoring
- **Device Types:** Support for various IoT devices including Door Sensors, Smart Locks, Light Switches, and Smart Lights.
- **Remote Control:** Turn devices on/off, lock/unlock, or open/close remotely through the web interface.
- **Hardware Simulation:** Includes a built-in simulator to mock real-time IoT hardware states and data.
### ⚠️ Alerts & Rule-Based Automation
- **Custom Rules:** Create IF/THEN automation rules (e.g., "If Door Sensor is Open, then turn on Smart Light").
- **Real-Time Alerts:** Receive instant notifications when specific security rules are triggered or device states change unexpectedly.
- **Event Logging:** Comprehensive tracking of all device interactions and system events for security auditing.
### 👥 Role-Based Access Control (RBAC)
- **Hierarchical Roles:** Secure access management using defined roles (Admin, Owner, Viewer).
- **Owner Dashboards:** Personalized dashboards for homeowners to track their properties and devices efficiently.
---
## 🛠️ 2. Tech Stack
| Layer | Technology | Tools & Environments |
| :--- | :--- | :--- |
| **Frontend** | HTML, CSS, JavaScript, JSP | NetBeans IDE, Web Browser |
| **Backend** | Java (Servlets, JSP), JDBC | Apache Tomcat / GlassFish Server |
| **Database** | SQL Server | SQL Server Management Studio (SSMS) |
| **Architecture** | MVC (Model-View-Controller) | Standard Java EE Structure |
---
## 🏗️ 3. Project Structure
```text
SmartHome/
├── src/java/com/smarthome/   # Java backend source code
│   ├── controller/           # Servlets handling HTTP requests
│   ├── dto/                  # Data Transfer Objects / Models
│   ├── dao/                  # Data Access Objects (JDBC logic)
│   └── utils/                # Utility classes (DB Connection, etc.)
├── web/                      # Frontend and Views
│   ├── WEB-INF/              # Configuration files (web.xml)
│   ├── css/                  # Styling files
│   ├── js/                   # Client-side validation and logic
│   └── *.jsp                 # Views: login.jsp, dashboard.jsp, device-list.jsp, rule-management.jsp
├── SmartHomeDatabase.sql     # SQL Server Database schema
└── README.md
```
---
## 📜 4. Development Standards & Rules
### Backend Contract (Java Servlets)
- All business logic is isolated in DAOs and DTOs, not in the Servlets.
- Servlets act purely as controllers, routing requests to JSP views and managing HTTP sessions.
- JDBC is used for secure SQL execution with `PreparedStatement` to prevent SQL injection.
### Frontend Architecture (JSP/HTML)
- **UI/UX Guidelines:** Clean, intuitive dashboard interface tailored for real-time device management.
- No heavy modern JS frameworks (React/Vue); instead, the project utilizes Vanilla JS for DOM manipulation and seamless integration with JSP logic.
### Data Flow
`User Action` ➔ `JSP Form/AJAX` ➔ `Java Servlet` ➔ `DAO (JDBC)` ➔ `SQL Server` ➔ `Servlet response` ➔ `JSP View update`.
---
## 🌿 5. Git Workflow
We strictly follow a feature-branch workflow to maintain a stable codebase.
- `main`: Production-ready code (DO NOT push directly).
- `develop`: Active integration branch.
- `feature/*`: Specific task branches (e.g., `feature/device-crud`, `feature/alert-system`).
- **Rule:** All merges to `develop` require a Pull Request (PR) reviewed by the Lead.
---
## 🧑‍💻 6. My Role & Contributions
**Role:** Team Lead / Fullstack Developer (Semester 4 - 2026)
As highlighted in my CV, my primary contributions to this teamwork project included:
- **Team Management:** Led the development team, coordinating tasks, reviewing code, and ensuring adherence to coding standards.
- **Backend Engineering:** Built robust backend CRUD operations using Java Servlets and JDBC for managing Users, Homes, Rooms, and Devices.
- **Frontend Development:** Designed and developed the "Owner Dashboards" using JSP, HTML, and CSS for intuitive device monitoring and management.
