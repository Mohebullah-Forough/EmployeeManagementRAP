@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'Z11EMP_RAP_TBL'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_11EMP_RAP_TBL
  provider contract transactional_query
  as projection on ZR_11EMP_RAP_TBL
  association [1..1] to ZR_11EMP_RAP_TBL as _BaseEntity on $projection.EmployeeID = _BaseEntity.EmployeeID
{
  key EmployeeID,
  FirstName,
  LastName,
  Email,
  Phone,
  DateOfBirth,
  
  @Consumption.valueHelpDefinition: [{  
  entity.element: 'GenderCode',
  entity.name: 'ZI_GENDER_VALUE_HELP'
         
        }]
  Gender,
  HireDate,
  @Semantics: {
    amount.currencyCode: 'Currencycode'
  }
  Salary,
  @Semantics: {
    amount.currencyCode: 'Currencycode'
  }
  AnnualSalary,
  @Semantics: {
    amount.currencyCode: 'Currencycode'
  }
  Bonus,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  Currencycode,
  
  @Consumption.valueHelpDefinition: [{ 
  
  entity.element: 'DepartmentId',
  entity.name  : 'Z06_DEPT_ID_VALUE_HELP'
   }]
  DepartmentID,
  
  //  z06: adding the value help for MANAGER ID field
  @Consumption.valueHelpDefinition: [{  
               entity.element: 'ManagerId',
               entity.name: 'z11_manager_id_value_help'
  }]

  ManagerID,
  EmployeeStatus,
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
