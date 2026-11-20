# Employee Directory

## 1. Project Overview

The **Employee Directory** is an ASP.NET Web Forms application built with C#, SQL Server and ADO.NET. It provides a web interface for managing employee information: adding, viewing, editing, deleting and searching employee records stored in a SQL Server database named `InternTraining`.

## 2. Technologies Used

- ASP.NET Web Forms
- C#
- .NET Framework 4.7.2
- SQL Server
- ADO.NET
- HTML, CSS, JavaScript
- IIS / IIS Express
- Visual Studio

## 3. Features

- **List Employees:** Displays name, email, position, department and hire date in a GridView.
- **Add Employee:** Adds a new employee with name, email, position, department and hire date.
- **Edit Employee:** Loads an existing employee's details into the form and updates the record.
- **Delete Employee:** Deletes an employee after a JavaScript confirmation prompt.
- **Search Employees:** Searches by first name, last name, email or department.
- **Department Dropdown:** Loads department names dynamically from the `Departments` table.
- **Client-Side Validation:** JavaScript validates every field and blocks form submission if any value is invalid.
- **Server-Side Validation:** C# code re-validates every submitted value before any INSERT or UPDATE.
- **Parameterized SQL Queries:** Every database command that receives a value uses ADO.NET `SqlParameter`s.

## 4. Security and Validation Summary

| Requirement | Status | Where implemented |
|---|---|---|
| Client-side validation | Implemented | `Employees.aspx` – JavaScript functions `validateName`, `validateEmail`, `validatePosition`, `validateDepartment`, `validateHireDate`, run on the form's `submit` event and while typing |
| Server-side validation | Implemented | `Employees.aspx.cs` – `btnSave_Click` (validation steps 1–10) plus the department-exists database check |
| Parameterized SQL queries | Implemented | `Employees.aspx.cs` – `LoadEmployees`, `btnSave_Click`, `AddEmployeeParameters`, `LoadEmployeeForEdit`, `DeleteEmployee` |
| No string-concatenated SQL | Confirmed | No user input is appended to any SQL command text; values are always passed through `cmd.Parameters` |

Validation exists on **both** the client and the server. The server never trusts the client, because JavaScript can be disabled or bypassed.

## 5. Prerequisites

- Windows operating system
- Visual Studio with ASP.NET and .NET Framework 4.7.2 development support
- .NET Framework 4.7.2
- Microsoft SQL Server (SQL Server Express is suitable)
- SQL Server Management Studio (SSMS)
- IIS or IIS Express
- ASP.NET 4.x and .NET Extensibility 4.x IIS features when using local IIS

## 6. Project Structure

| File | Purpose |
|---|---|
| `Employees.aspx` | Page markup, styling and client-side JavaScript validation |
| `Employees.aspx.cs` | Code-behind: server-side validation and all database operations |
| `Employees.aspx.designer.cs` | Auto-generated control declarations |
| `DAL/DBConnection.cs` | Creates `SqlConnection` objects from the `EmployeeDB` connection string |
| `Web.config` | Connection string, compilation settings and default document |
| `EmployeeDirectory.sql` | Database and table creation script with sample departments |

## 7. Database Setup

1. Open SQL Server Management Studio (SSMS) and connect to your SQL Server instance.
2. Open `EmployeeDirectory.sql`.
3. Confirm you are connected to the intended instance.
4. Execute the script in an environment where the `InternTraining` database and its tables do not already exist.

**Important:** The script contains `CREATE DATABASE` and `CREATE TABLE` statements. Do not run it again over an existing database or tables.

### Departments Table

| Column | Data type | Description |
|---|---|---|
| Id | INT, Primary Key | Department identifier |
| Name | NVARCHAR(100), NOT NULL | Department name |

Sample departments inserted by the script: IT, HR, Finance, Marketing, Development.

### Employees Table

| Column | Data type | Description |
|---|---|---|
| Id | INT, Primary Key | Employee identifier |
| FirstName | NVARCHAR(50), NOT NULL | First name |
| LastName | NVARCHAR(50), NULL | Last name |
| Email | NVARCHAR(100), NOT NULL | Email address |
| Position | NVARCHAR(100), NOT NULL | Job position |
| DepartmentId | INT, NOT NULL | Foreign key to `Departments.Id` (`FK_Employees_Departments`) |
| HireDate | DATE, NOT NULL | Hire date |
| Salary | DECIMAL(18,2), DEFAULT 0 | Salary |

### Employee ID Generation

`Id` is a regular integer primary key, not an `IDENTITY` column. The application generates the next ID with `ISNULL(MAX(Id), 0) + 1` inside a serializable transaction using `TABLOCKX, HOLDLOCK`, so concurrent inserts cannot receive the same ID. If the key design changes (for example to `IDENTITY`), the INSERT logic must be updated to match.

## 8. Connection String

The application uses the connection string named `EmployeeDB` in `Web.config`:

```xml
<connectionStrings>
    <add name="EmployeeDB"
         connectionString="Data Source=LAPTOP-ASMA2TOV\SQLEXPRESS;Initial Catalog=InternTraining;Integrated Security=True;Connect Timeout=30;"
         providerName="System.Data.SqlClient" />
</connectionStrings>
```

When running on another computer, change `Data Source` to that computer's SQL Server instance name. The project uses Windows Authentication (`Integrated Security=True`), so the Windows account (or IIS application-pool identity) running the application must have access to the `InternTraining` database. Do not store passwords or other secrets in source control.

## 9. Run the Application in Visual Studio

1. Open the `EmployeeDirectory` solution in Visual Studio.
2. Confirm that `DAL/DBConnection.cs` and the other project files are present.
3. Check that the `EmployeeDB` connection string points to your SQL Server instance.
4. Confirm that `InternTraining` contains the `Departments` and `Employees` tables.
5. Select **Build → Rebuild Solution**.
6. Press **F5** (IIS Express). The Employee Directory page opens in the browser.

`Web.config` sets `Employees.aspx` as the default document.

## 10. IIS Deployment

### Step 1: Enable IIS Features

In **Control Panel → Programs → Turn Windows features on or off**, enable: Internet Information Services, World Wide Web Services, Application Development Features, ASP.NET 4.x, .NET Extensibility 4.x, ISAPI Extensions and ISAPI Filters.

### Step 2: Configure the Website

In **IIS Manager**, select the hosting website and confirm its port and physical path. Keep existing settings for other local projects unless instructed otherwise.

### Step 3: Configure the Application

1. Right-click the `EmployeeDirectory` folder and choose **Convert to Application** (if not already an application).
2. Use an application pool with **.NET CLR v4.0** and **Integrated** pipeline mode.
3. Give the application-pool identity read and execute permission on the application folder, including `Web.config`.

### Step 4: Verify the Database Connection

Confirm SQL Server is running, the connection string is correct, and the application-pool identity has access to `InternTraining`.

### Step 5: Run

Open the URL for your configuration, for example `http://localhost:8081/EmployeeDirectory/Employees.aspx`. The actual URL depends on your IIS port and application name.

**Before production use:** set `debug="false"` in the `<compilation>` element of `Web.config` and configure `<customErrors mode="RemoteOnly" />` so detailed error information is not shown to remote users.

## 11. Validation

### Client-Side Validation (JavaScript)

Implemented in `Employees.aspx`. Fields are validated as the user types or changes a value, and **all fields are validated again when the form is submitted**. If any field is invalid, `event.preventDefault()` stops the submission and an error summary is shown. The Clear button bypasses validation.

| Field | Client-side rules |
|---|---|
| Name | Required; letters, spaces, hyphens and apostrophes only |
| Email | Required; must match the `name@domain.tld` format |
| Position | Required; must start with a letter and use only letters, digits, spaces and `& . , ( ) / -`; maximum 100 characters |
| Department | A department must be selected |
| Hire date | Required, valid date, not in the future |

### Server-Side Validation (C#)

Implemented in `Employees.aspx.cs`, in `btnSave_Click`, before any INSERT or UPDATE:

1. All required fields are present.
2. Name matches the allowed pattern.
3. First name is at most 50 characters.
4. Last name is at most 50 characters.
5. Email matches the expected format and is at most 100 characters.
6. Position matches the allowed pattern and is at most 100 characters.
7. Department ID is a valid positive integer.
8. Hire date matches the `yyyy-MM-dd` format.
9. Hire date is not in the future.
10. Employee ID (hidden field) is a valid positive integer when updating.

After these checks, a parameterized query confirms that the selected department exists in the database.

## 12. CRUD Operations

- **Create:** Inserts a new row into `dbo.Employees` (salary defaults to `0`).
- **Read:** Displays employees in the GridView; department names come from a join with `dbo.Departments`.
- **Update:** Updates an existing employee by ID.
- **Delete:** Deletes an employee by ID after a confirmation prompt.
- **Search:** Filters by first name, last name, email or department name.

## 13. SQL Injection Prevention – Parameterized Queries

All database commands that receive values use ADO.NET `SqlCommand` with typed `SqlParameter`s. User input is **never concatenated** into SQL text, so supplied values are treated strictly as data and not as executable SQL.

| Operation | Method | Parameters |
|---|---|---|
| Search | `LoadEmployees` | `@Search` |
| Department check | `btnSave_Click` | `@DepartmentId` |
| Insert | `btnSave_Click` + `AddEmployeeParameters` | `@FirstName`, `@LastName`, `@Email`, `@Position`, `@DepartmentId`, `@HireDate` |
| Update | `btnSave_Click` + `AddEmployeeParameters` | the same as insert, plus `@Id` |
| Edit lookup | `LoadEmployeeForEdit` | `@Id` |
| Delete | `DeleteEmployee` | `@Id` |

Queries with no user input (loading the department list) contain no variable values.

### Search Query

```csharp
string query = @"
    SELECT e.Id,
           e.FirstName + ' ' + e.LastName AS FullName,
           e.Email, e.Position,
           d.Name AS DepartmentName,
           e.HireDate, e.DepartmentId
    FROM dbo.Employees e
    INNER JOIN dbo.Departments d ON e.DepartmentId = d.Id
    WHERE e.FirstName LIKE @Search
       OR e.LastName  LIKE @Search
       OR e.Email     LIKE @Search
       OR d.Name      LIKE @Search
    ORDER BY e.Id DESC";

using (SqlCommand cmd = new SqlCommand(query, con))
{
    cmd.Parameters.Add("@Search", SqlDbType.NVarChar, 100).Value =
        "%" + txtSearch.Text.Trim() + "%";
    ...
}
```

### Update Query

```csharp
string query = @"
    UPDATE dbo.Employees
    SET FirstName = @FirstName,
        LastName = @LastName,
        Email = @Email,
        Position = @Position,
        DepartmentId = @DepartmentId,
        HireDate = @HireDate
    WHERE Id = @Id";

AddEmployeeParameters(cmd, firstName, lastName, email,
                      position, departmentId, hireDate);
cmd.Parameters.Add("@Id", SqlDbType.Int).Value = employeeId;
```

### Delete Query

```csharp
string query = "DELETE FROM dbo.Employees WHERE Id = @Id";
cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
```

Note that the `"%" + ... + "%"` in the search is applied to the **parameter value**, not to the SQL text.

## 14. Testing Checklist

Mark each item only after confirming it works.

### CRUD and Search

- [ ] Department dropdown loads department names.
- [ ] Existing employees appear in the GridView.
- [ ] A valid employee can be added.
- [ ] A new employee receives an unused ID.
- [ ] An employee can be edited.
- [ ] An employee can be deleted.
- [ ] Delete confirmation appears before deletion.
- [ ] Search works by first name and last name.
- [ ] Search works by email.
- [ ] Search works by department.
- [ ] Clear resets the form.

### Validation

- [ ] Client-side validation rejects empty required fields.
- [ ] Client-side validation rejects invalid name and email formats.
- [ ] Client-side validation rejects an invalid position format.
- [ ] Client-side validation rejects a missing department.
- [ ] Client-side validation rejects a missing, invalid or future hire date.
- [ ] Server-side validation rejects invalid or missing values (test with JavaScript disabled).
- [ ] Server-side validation rejects an invalid department ID.
- [ ] Server-side validation rejects a future hire date.

### Database Security

- [ ] Search uses a parameterized query.
- [ ] INSERT uses parameters for all employee values.
- [ ] UPDATE uses parameters for all employee values and the ID.
- [ ] DELETE uses a parameter for the ID.
- [ ] Employee lookup and department-existence check use parameters.
- [ ] Entering `'; DROP TABLE Employees; --` in the search box returns no results and does not affect the database.
- [ ] No user input is concatenated into SQL command text.

## 15. Screenshots

Save screenshots in a `Screenshots` folder and update the paths to match your filenames.

| Feature | File |
|---|---|
| Employee list | `Screenshots/employee-list.png` |
| Add employee | `Screenshots/add-employee.png` |
| Edit employee | `Screenshots/edit-employee.png` |
| Search | `Screenshots/search-employee.png` |
| Delete confirmation | `Screenshots/delete-confirmation.png` |
| Validation errors | `Screenshots/validation-errors.png` |

## 16. Current Application Notes and Limitations

- The form does not collect salary; new employees are inserted with a salary of `0`.
- The full name is split into first and last name at the first space. If only one name is entered, the last name is stored as an empty string.
- Email addresses are validated for format but not checked for uniqueness.
- Search treats `%` and `_` typed by the user as LIKE wildcards. This does not affect security, only the matching behavior.
- The employee ID is generated by the application because the schema does not use `IDENTITY`.

## 17. Conclusion

The Employee Directory demonstrates ASP.NET Web Forms development, C#, SQL Server integration with ADO.NET, validation on both the client and the server, full CRUD operations, and the use of parameterized queries to prevent SQL injection.