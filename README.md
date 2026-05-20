# NexusBank - Full Stack Bank Management System

A robust, full-stack Bank Management System built using Spring Boot, Hibernate, MySQL, and JSP with a Model-View-Controller (MVC) architecture. 

## 🚀 Project Overview

NexusBank provides a seamless digital banking experience. It features user registration, secure login, account management, and financial transactions such as deposits, withdrawals, and inter-account transfers. The application also includes an Admin Dashboard for monitoring all registered users.

## 🛠️ Tech Stack

- **Backend:** Java 17, Spring Boot, Spring MVC, Spring Data JPA, Hibernate
- **Frontend:** JSP, HTML5, CSS3 (Custom responsive design), JavaScript
- **Database:** MySQL
- **Build Tool:** Maven
- **Security:** Session-based authentication, BCrypt Password Encryption

## ✨ Features

- **User Authentication:** Secure Registration and Login.
- **Account Management:** View Account Balance, Number, and Details.
- **Financial Transactions:**
  - Deposit Money
  - Withdraw Money
  - Transfer Money to other NexusBank accounts
- **Transaction History:** Detailed chronological list of all account activities.
- **Admin Panel:** View all registered accounts and system statistics.
- **Data Validation:** Backend validations using Jakarta Validation.
- **Responsive UI:** Custom CSS designed for modern, clean user experience across devices.

## 📸 Screenshots

*(Add your screenshots here)*
- `Dashboard`: Showcasing balance cards and quick action buttons.
- `Transaction History`: Tabular view of deposits, withdrawals, and transfers.
- `Admin View`: Table of all users.

## ⚙️ Installation & Setup

Follow these steps to run the project locally.

### 1. Prerequisites
- Java Development Kit (JDK) 17 or higher
- Maven installed
- MySQL Server installed and running

### 2. Database Setup
Log in to your MySQL server and create the database:
```sql
CREATE DATABASE bank_db;
```
*(Hibernate will automatically create the required tables when the application starts).*

### 3. Configure Application Properties
Open `src/main/resources/application.properties` and verify your MySQL credentials:
```properties
spring.datasource.username=root
spring.datasource.password=root
```
*Change `root` to your actual MySQL username and password if different.*

### 4. Build and Run
Navigate to the project root directory and run the application using Maven:
```bash
mvn clean install
mvn spring-boot:run
```
Alternatively, you can run the `BmsApplication.java` main class directly from your IDE (IntelliJ IDEA or Eclipse).

### 5. Access the Application
Open your web browser and go to:
```
http://localhost:8080
```

## 🔮 Future Improvements

- Integrate Spring Security for more robust role-based access control.
- Implement pagination for the transaction history table.
- Add email notifications for successful transfers.
- Add profile picture uploads and profile update capabilities.
- Integrate a real payment gateway for external deposits.
- Migrate the frontend to a modern SPA framework (React/Angular) via REST APIs.

## 📄 License
This project is open-source and available under the MIT License.
