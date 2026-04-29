# 🏏 SRH Team & Player Management System (IPL 2026 Edition)

A premium, high-fidelity Spring Boot web application designed for managing the **Sunrisers Hyderabad** (SRH) 2026 squad. This system features a sophisticated dark-themed UI, robust CRUD operations, and pre-seeded official roster data for the 2026 season.

---

## 📸 Project Showcase
The application has been overhauled with a **Premium Dark Theme** featuring:
- **Glassmorphism UI**: Modern transparent card designs with orange glowing accents.
- **Dynamic Player Cards**: Role-based color coding (Batsmen: Blue, Bowlers: Red, All-rounders: Green).
- **Responsive Layout**: Optimized for all screen sizes from mobile to desktop.
- **Jersey Badging**: Custom-styled jersey number display for every player.

---

## 🏗 System Architecture & Entities
The system follows a strict MVC (Model-View-Controller) architecture using:
- **Entities**:
  - `Team`: Manages franchise details (Name, Home Ground, Coach, Captain).
  - `Player`: Comprehensive player profiles (Jersey #, Role, Nationality, Matches, Style).
- **Relationship**: `@OneToMany` (Team → Players) and `@ManyToOne` (Player → Team).

---

## ✨ Core Features
- **Official 2026 Squad**: Pre-populated with the complete 25-player SRH roster (Pat Cummins, Travis Head, Abhishek Sharma, etc.).
- **Smart Management**: Full CRUD capabilities to Add, View, and Edit player profiles.
- **Advanced Filtering**: Search by name or filter the entire squad by role (🏏 Batsmen, ⚡ Bowlers, 🌟 All-rounders, 🧤 Keepers).
- **Data Integrity**: Automated validation for unique jersey numbers and mandatory fields.
- **In-Memory Persistence**: Powered by H2 database for zero-config local development.

---

## 🛠 Tech Stack
- **Core**: Java 17, Spring Boot 3.2.5
- **Persistence**: Spring Data JPA, H2 Database, MySQL (Optional)
- **UI/UX**: JSP, JSTL, Bootstrap 5.3, CSS3 Custom Tokens
- **Design**: Google Fonts (Inter), Bootstrap Icons
- **Build**: Maven

---

## 🚀 Getting Started

### Prerequisites
- **JDK 17** or higher
- **Maven** (optional, wrapper included)

### Running Locally
1. **Kill existing processes** on port 8081 (if any):
   ```powershell
   # Windows PowerShell
   Stop-Process -Id (Get-NetTCPConnection -LocalPort 8081).OwningProcess -Force
   ```

2. **Launch the application**:
   ```powershell
   ./mvnw spring-boot:run
   ```

3. **Access the portal**:
   Navigate to [**http://localhost:8081**](http://localhost:8081)

---

## 📂 Project Structure
```text
SRH-Team-Player-Management-System/
├── src/main/java/com/srh/management/
│   ├── config/       # Data Initializer (2026 Squad Setup)
│   ├── controller/   # Web Controllers (MVC)
│   ├── entity/       # JPA Database Entities
│   ├── repository/   # Spring Data Repositories
│   └── service/      # Business Logic Layer
├── src/main/resources/
│   ├── static/css/   # Premium Dark Theme Styles
│   └── application.properties # Server & DB Config
└── src/main/webapp/WEB-INF/jsp/
    ├── navbar.jsp    # Global Navigation (with SRH Logo)
    ├── index.jsp     # Home Dashboard
    ├── players.jsp   # Squad Roster (Grid Layout)
    └── footer.jsp    # Global Footer
```

---

## 📝 Compliance & Requirements
- [x] Implemented **Join Fetch** queries for optimized performance.
- [x] Applied **Service-Repository** pattern for clean separation of concerns.
- [x] Integrated **Official SRH Brand Logo** and color palette.
- [x] Provided comprehensive unit tests using **JUnit 5** and **Mockito**.

---
*Created for the Sunrisers Hyderabad Orange Army. 🦅*
