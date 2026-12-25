
# Step 1: Define the location of the employee CSV file
$EmployeeFile = Join-Path $PSScriptRoot "../Data/Employees.csv"

# Step 2: Check whether the employee file exists
if (Test-Path $EmployeeFile) {

    # Step 3: Import employee information
    $Employees = Import-Csv -Path $EmployeeFile

    # Step 4: Display employee information
    foreach ($Employee in $Employees) {

        Write-Host "Employee ID: $($Employee.EmployeeID)"
        Write-Host "Name: $($Employee.Name)"
        Write-Host "Department: $($Employee.Department)"
        Write-Host "Job Title: $($Employee.JobTitle)"
        Write-Host "-----------------------------"
    }

}
else {
    Write-Host "Employee CSV file not found!"
}
