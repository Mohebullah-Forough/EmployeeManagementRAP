@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'Z11PROJ_ASSIGN'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_11PROJ_ASSIGN
  as select from Z11_PROJ_ASSIGN as proj_assign
{
  key assignment_id as AssignmentID,
  employee_id as EmployeeID,
  project_id as ProjectID,
  role as Role,
  assignment_date as AssignmentDate,
  release_date as ReleaseDate,
  assignment_status as AssignmentStatus,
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
