function validateEmployeeForm() {

    // Get form values
    let firstName = document.getElementById("FirstName").value.trim();
    let lastName = document.getElementById("LastName").value.trim();
    let email = document.getElementById("Email").value.trim();
    let departmentId = document.getElementById("DepartmentId").value;
    let hireDate = document.getElementById("HireDate").value;
    let salary = document.getElementById("Salary").value;
    let position = document.getElementById("Position").value.trim();

    // Validate First Name
    if (firstName === "") {
        alert("Please enter First Name.");
        return false;
    }

    if (firstName.length > 100) {
        alert("First Name must not exceed 100 characters.");
        return false;
    }

    // Validate Last Name
    if (lastName === "") {
        alert("Please enter Last Name.");
        return false;
    }

    if (lastName.length > 100) {
        alert("Last Name must not exceed 100 characters.");
        return false;
    }

    // Validate Email
    let emailPattern = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;

    if (!emailPattern.test(email)) {
        alert("Please enter a valid Email Address.");
        return false;
    }

    // Validate Department ID
    if (departmentId === "" || !Number.isInteger(Number(departmentId)) || Number(departmentId) <= 0) {
        alert("Please select a department.");
        return false;
    }

    // Validate Hire Date
    if (hireDate === "") {
        alert("Please select Hire Date.");
        return false;
    }

    // Validate Salary
    if (salary === "" || Number(salary) < 0 || !Number.isFinite(Number(salary))) {
        alert("Please enter a valid Salary.");
        return false;
    }

    // Validate Position
    if (position === "") {
        alert("Please enter Position.");
        return false;
    }

    if (position.length > 200) {
        alert("Position must not exceed 200 characters.");
        return false;
    }

    // All validations passed
    return true;
}