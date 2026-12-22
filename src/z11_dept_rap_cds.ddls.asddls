@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Departement CDS view for RAP application'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_dept_rap_cds 
        as select from z11_dept_rap_tbl
        
        association[0..*] to z11_emp_rap_tbl as _Employee
        on $projection.DepartmentId = _Employee.department_id
{
    key department_id as DepartmentId,
    department_name as DepartmentName,
    description as Description,
    location as Location,
    manager_id as ManagerId,
    created_on as CreatedOn,
    status as Status,
    
    _Employee
}
