@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value help view for dept status code'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_d_status_value_help 
            as select from z11_dept_status
{
    @UI.lineItem: [{ position : 10 }]
    key code_id as CodeId,
    @UI.lineItem: [{ position : 20 }]
    dept_code as DeptCode,
    @UI.lineItem: [{ position : 30 }]
    dept_exp as DeptExp
}
