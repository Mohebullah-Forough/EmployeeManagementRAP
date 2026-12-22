@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Project assignment to employee CDS view'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_proj_assign_cds 
    as select from z11_proj_assign
    
    association [1..1] to z11_emp_rap_tbl as _Employee
    on $projection.EmployeeId = _Employee.employee_id

  association [1..1] to z11_proj_rap_tbl as _Project
    on $projection.ProjectId = _Project.project_id
    
{
    key assignment_id as AssignmentId,
    employee_id as EmployeeId,
    project_id as ProjectId,
    role as Role,
    assignment_date as AssignmentDate,
    release_date as ReleaseDate,
    assignment_status as AssignmentStatus,
    
    _Employee,
    _Project
}
