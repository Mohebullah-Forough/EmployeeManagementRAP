@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'Z11PROJ_RAP_TBL'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_11PROJ_RAP_TBL
  as select from Z11_PROJ_RAP_TBL as proj
{
  key project_id as ProjectID,
  project_name as ProjectName,
  description as Description,
  start_date as StartDate,
  end_date as EndDate,
  @Semantics.amount.currencyCode: 'Currencycode'
  budget as Budget,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  currencycode as Currencycode,
  project_status as ProjectStatus,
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
