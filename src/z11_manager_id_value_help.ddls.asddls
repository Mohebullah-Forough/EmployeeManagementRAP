@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value help for manager id'
@Metadata.ignorePropagatedAnnotations: true


// z11:  created the cds view as value help 
define view entity z11_manager_id_value_help as select from z11_emp_rap_tbl
{
    @UI.lineItem: [{position: 10  }]
    key employee_id as EmployeeId,
    @UI.lineItem: [{position: 20  }]
    manager_id as ManagerId
    
}
