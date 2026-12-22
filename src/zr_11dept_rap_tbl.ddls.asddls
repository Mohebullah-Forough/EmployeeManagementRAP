@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'Z11DEPT_RAP_TBL'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_11DEPT_RAP_TBL
  as select from z11_dept_rap_tbl as dept
{
  key department_id as DepartmentID,
  department_name as DepartmentName,
  description as Description,
  location as Location,
  manager_id as ManagerID,
  created_on as CreatedOn,
  status as Status,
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
