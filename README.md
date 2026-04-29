# SRH Team & Player Management System

This is a Spring Boot web application built to manage information for IPL Teams and Players. It was developed to demonstrate CRUD operations, entity relationships, and Spring MVC architecture using JSP.

## 🏗 Entities & Relationships
The application manages two primary entities:
- **Team**: Represents a cricket team (e.g., Sunrisers Hyderabad).
- **Player**: Represents a cricket player.

**Relationship:** 
- A `Team` can have multiple `Player`s (`@OneToMany`).
- A `Player` belongs to exactly one `Team` (`@ManyToOne`).

## ✨ Features Implemented
- **Create Operation:** Add a new player through a JSP form. Form submissions are handled by a controller that saves the data to an in-memory database. Includes exception handling for integrity constraints (e.g., duplicate jersey numbers).
- **Read Operation:** Display a list of all players and their teams on a JSP view. Implements a **custom query** in the repository layer using an `INNER JOIN` (`JOIN FETCH`) between Players and Teams to efficiently retrieve data.
- **Update Operation:** Edit existing player details via a populated form and save changes to the database.
- **Data Initialization:** The database is automatically populated with sample Teams and Players when the application starts using Spring Boot's `CommandLineRunner`.

## 🛠 Technologies Used
- **Backend:** Java 17, Spring Boot, Spring Web MVC, Spring Data JPA
- **Database:** H2 Database (In-Memory)
- **Frontend:** JSP (JavaServer Pages), JSTL, Bootstrap CSS
- **Testing:** JUnit 5, Mockito

## 🚀 Getting Started

### Prerequisites
- JDK 17 or higher
- Maven (or use the included Maven Wrapper `mvnw`)

### Running the Application Locally
1. Clone this repository (if hosted on GitHub):
   ```bash
   git clone <your-repository-url>
   cd SRH
   ```
2. Run the application using the Maven wrapper:
   ```bash
   # On Windows
   ./mvnw.cmd spring-boot:run

   # On Mac/Linux
   ./mvnw spring-boot:run
   ```
3. Open your web browser and navigate to:
   [http://localhost:8080](http://localhost:8080)

### Running Unit Tests
To execute the JUnit and Mockito test suites for the repository and service layers, run:
```bash
./mvnw test
```

## 📝 Assignment Requirements Checked
- [x] Two entities identified (Teams and Players).
- [x] Create, Read, Update operations implemented.
- [x] Database populated with sample data.
- [x] JPA Annotations (`@Entity`, `@Id`, `@OneToMany`) used correctly.
- [x] Repository layer includes `JpaRepository` and a custom Inner Join query.
- [x] Service layer handles business logic.
- [x] Controller layer utilizes Spring MVC and proper data binding.
- [x] View layer implemented with JSP and formatted with CSS.
- [x] Unit tests written using JUnit and Mockito.
