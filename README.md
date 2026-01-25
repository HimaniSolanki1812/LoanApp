# Loan Application Management System

## Description
**Loan Application Management System** is a professional ASP.NET WebForms web application designed to streamline the management of loan applications.  
It enables financial institutions and banks to securely record, track, and discard loan applications while ensuring accurate handling of account and customer data. The system is intuitive, user-friendly, and fully integrated with a SQL Server database.

---

## Features
- Add, view, and manage loan applications efficiently.  
- Fetch comprehensive loan details, including account holder information.  
- Discard (delete) loan applications safely from the database.  
- Dropdown selections for Loan Category (Home, Personal, Education) and Loan Type (Fixed, Floating).  
- Clean and intuitive user interface for smooth navigation.  
- SQL Server database integration for reliable storage and retrieval of loan and account information.

---

## Technologies Used
- **Frontend:** ASP.NET WebForms  
- **Backend:** C# (.NET Framework)  
- **Database:** SQL Server (LocalDB)  
- **IDE:** Visual Studio  
- **Version Control:** Git and GitHub  

---

## Database Structure
- **Account Table:** Stores account numbers and account holder names.  
- **Loan Table:** Stores loan details including LoanNo, AccountNo, LoanCategory, LoanType, Amount, IssueDate, CurrentAddress, and LoanRemarks.  

---

## Usage
1. Clone this repository.  
2. Open the solution in Visual Studio.  
3. Ensure the database file (`loan_application.mdf`) path is correct in the connection string.  
4. Build and run the project.  
5. Enter a Loan Number and click **Get Loan Details** to view all information.  
6. Click **Discard Application** to remove the loan record from the database.  

---

## Author
- [Himani Solanki]
