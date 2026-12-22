@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'Z11DEPT_RAP_TBL'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_11DEPT_RAP_TBL
  provider contract transactional_query
  as projection on ZR_11DEPT_RAP_TBL
  association [1..1] to ZR_11DEPT_RAP_TBL as _BaseEntity on $projection.DepartmentID = _BaseEntity.DepartmentID
{
  key DepartmentID,
  DepartmentName,
  Description,
  Location,
  
//  z11: adding the value help for MANAGER ID field
  @Consumption.valueHelpDefinition: [{
            entity : {
                        name :  'z11_manager_id_value_help',
                        element : 'ManagerId'
                     } 
            }]
  ManagerID,
  CreatedOn,
  @Consumption.valueHelpDefinition: [{
                                        entity.name: 'z11_d_status_value_help',
                                        entity.element: 'DeptCode'
                                      }]
  
  Status,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  LastChangedBy,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LastChangedAt,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
