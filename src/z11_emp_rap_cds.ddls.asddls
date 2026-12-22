@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee CDS View for RAP'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_emp_rap_CDS 
    as select from z11_emp_rap_tbl
    
     association [0..1] to z11_dept_rap_tbl as _Department
    on $projection.DepartmentId = _Department.department_id

    association [0..*] to z11_proj_assign as _Assignment
    on $projection.EmployeeId = _Assignment.employee_id
    
{
    key employee_id as EmployeeId,
    first_name as FirstName,
    last_name as LastName,
    email as Email,
    phone as Phone,
    date_of_birth as DateOfBirth,
    gender as Gender,
    hire_date as HireDate,
    @Semantics.amount.currencyCode: 'currencycode'
    salary as Salary,
    @Semantics.amount.currencyCode: 'currencycode'
    annual_salary as AnnualSalary,
    @Semantics.amount.currencyCode: 'currencycode'
    bonus as Bonus,
    currencycode as Currencycode,
    department_id as DepartmentId,
    manager_id as ManagerId,
    employee_status as EmployeeStatus,
    
    _Department,
    _Assignment
}
