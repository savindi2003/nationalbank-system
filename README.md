# 🏦 National Bank - Core Banking System

[![Platform](https://img.shields.io/badge/platform-Web-brightgreen)]()
[![Backend](https://img.shields.io/badge/backend-Java%20EE-blue)]()
[![Technology](https://img.shields.io/badge/framework-EJB-orange)]()
[![Database](https://img.shields.io/badge/database-MySQL-lightgrey)]()
[![Server](https://img.shields.io/badge/server-GlassFish-blue)]()
[![License](https://img.shields.io/badge/license-MIT-green)]()

---

## 🏷️ Situation

A **national bank** is upgrading its **core banking system** to enhance operational efficiency and customer service.  
The system manages **critical banking functions** such as:
- Customer account management  
- Financial transaction processing  
- Scheduled fund transfers  
- Automated interest calculations  
- Daily balance updates  
- Periodic financial reports  

To achieve this, the system leverages **Enterprise JavaBeans (EJB)** — particularly **Timer Services** — to execute **time-sensitive operations** automatically at scheduled intervals.  
This ensures secure, accurate, and efficient processing of all banking transactions while maintaining **data integrity** across the system.

---

## ✨ Key Features

- 👥 **Role-based access control**
  - `SUPER_ADMIN` – Manage admins and oversee system operations  
  - `ADMIN` – Manage bank users, accounts, and reports  
  - `USER_T (Teller)` – Handle daily transactions  
  - `USER_CS (Customer Officer)` – Manage customer details and service requests  
- 💰 **Fund Transfer Management**
  - Real-time and scheduled transfers between accounts  
- ⏱️ **Automated Scheduled Transactions**
  - Uses **EJB Timer Service** to process transfers and interest calculations periodically  
- 📊 **Transaction History & Reports**
  - View, filter, and export detailed transaction logs  
- 🔐 **Secure Transaction Processing**
  - Ensures atomicity, consistency, and rollback safety  
- 🧾 **Audit Logs**
  - Tracks all system and user activities for compliance  

---

## 🧱 Tech Stack

| Layer | Technology |
|--------|-------------|
| **Frontend** | JSP, HTML, CSS, JavaScript |
| **Backend** | Java EE (Servlets, EJB, JDBC) |
| **Business Logic** | Enterprise JavaBeans (Stateless, Singleton, Timer Service) |
| **Database** | MySQL |
| **Server** | GlassFish Server |
| **Architecture** | MVC + Layered Design Pattern |

---

## 🧠 Core Modules

### 🏦 Account Management
Create, update, and manage customer accounts and balances.  
Handles deposit, withdrawal, and account verification.

### 💸 Transaction Management
Supports both **instant transfers** and **scheduled transactions** using **EJB Timer Service**.

### ⏱️ EJB Timer Service
Automatically triggers scheduled fund transfers, daily balance updates, and interest calculations.

### 🔐 Authentication & Authorization
Manages multi-role logins with secure session handling.

### 📊 Reporting Module
Generates monthly or yearly transaction and customer reports.

---

## 👩‍💻 Author
**Savindi Duleesha**  
📧 savindiduleesha@gmail.com  
🌐 [Portfolio](https://savindi2003.github.io/my-portfolio/)

---

## 📜 License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.


