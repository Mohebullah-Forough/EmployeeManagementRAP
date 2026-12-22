@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Project CDS for RAP'
@Metadata.ignorePropagatedAnnotations: true
define view entity z11_proj_rap_cds 
        as select from z11_proj_rap_tbl
        
    association [0..*] to z11_proj_assign as _Assignment
    on $projection.ProjectId = _Assignment.project_id
{
    key project_id as ProjectId,
    project_name as ProjectName,
    description as Description,
    start_date as StartDate,
    end_date as EndDate,
    @Semantics.amount.currencyCode: 'currencycode'
    budget as Budget,
    currencycode as Currencycode,
    project_status as ProjectStatus,
    
    _Assignment
}
