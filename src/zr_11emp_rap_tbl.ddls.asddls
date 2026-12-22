@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'Z11EMP_RAP_TBL'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_11EMP_RAP_TBL
  as select from Z11_EMP_RAP_TBL as emp
{
  key employee_id as EmployeeID,
  first_name as FirstName,
  last_name as LastName,
  email as Email,
  phone as Phone,
  date_of_birth as DateOfBirth,
  gender as Gender,
  hire_date as HireDate,
  @Semantics.amount.currencyCode: 'Currencycode'
  salary as Salary,
  @Semantics.amount.currencyCode: 'Currencycode'
  annual_salary as AnnualSalary,
  @Semantics.amount.currencyCode: 'Currencycode'
  bonus as Bonus,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  currencycode as Currencycode,
  department_id as DepartmentID,
  manager_id as ManagerID,
  employee_status as EmployeeStatus,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
