USE InternTraining;
GO

IF OBJECT_ID('dbo.Departments', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Departments
    (
        Id INT NOT NULL PRIMARY KEY,
        Name NVARCHAR(100) NOT NULL UNIQUE
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Departments)
BEGIN
    INSERT INTO dbo.Departments (Id, Name)
    VALUES
    (1, 'Human Resources'),
    (2, 'Information Technology'),
    (3, 'Finance');
END;
GO

IF OBJECT_ID('dbo.Employees', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Employees
    (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        FirstName NVARCHAR(100) NOT NULL,
        LastName NVARCHAR(100) NOT NULL,
        Email NVARCHAR(200) NOT NULL UNIQUE,
        DepartmentId INT NOT NULL,
        HireDate DATE NOT NULL,
        Salary DECIMAL(9,2) NOT NULL,
        Position NVARCHAR(200) NOT NULL,
        CONSTRAINT FK_Employees_Departments
            FOREIGN KEY (DepartmentId) REFERENCES dbo.Departments(Id)
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Employees)
BEGIN
    INSERT INTO dbo.Employees
    (FirstName, LastName, Email, DepartmentId, HireDate, Salary, Position)
    VALUES
    ('John', 'Smith', 'john.smith@example.com', 1, '2024-01-15', 45000, 'Software Developer'),
    ('Mary', 'John', 'mary.john@example.com', 2, '2023-06-10', 55000, 'HR Executive'),
    ('David', 'Kumar', 'david.kumar@example.com', 3, '2022-09-20', 65000, 'Project Manager');
END;
GO

SELECT * FROM dbo.Employees;
GO