@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'Z11PROJ_RAP_TBL'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_11PROJ_RAP_TBL
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_11PROJ_RAP_TBL
  association [1..1] to ZR_11PROJ_RAP_TBL as _BaseEntity on $projection.PROJECTID = _BaseEntity.PROJECTID
{
  key ProjectID,
  ProjectName,
  Description,
  StartDate,
  EndDate,
  @Semantics: {
    Amount.Currencycode: 'Currencycode'
  }
  Budget,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  Currencycode,
  ProjectStatus,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
