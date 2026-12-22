@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Department ID Value Help'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_DEPT_ID_VALUE_HELP as select from z11_dept_rap_tbl
{
    @UI.lineItem: [{ position : 10 }]
    key department_id as DepartmentId,
    @UI.lineItem: [{ position :20 }]
    department_name as DepartmentName
   
}
