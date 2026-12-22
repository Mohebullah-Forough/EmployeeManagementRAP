@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'Z11PROJ_ASSIGN'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_11PROJ_ASSIGN
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_11PROJ_ASSIGN
  association [1..1] to ZR_11PROJ_ASSIGN as _BaseEntity on $projection.ASSIGNMENTID = _BaseEntity.ASSIGNMENTID
{
  key AssignmentID,
  EmployeeID,
  ProjectID,
  Role,
  AssignmentDate,
  ReleaseDate,
  AssignmentStatus,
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
