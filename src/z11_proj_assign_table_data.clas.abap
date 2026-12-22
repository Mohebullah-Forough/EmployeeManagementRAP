CLASS z11_proj_assign_table_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11_proj_assign_table_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    DATA proj_assign_data_tbl TYPE TABLE OF z11_proj_assign.

    proj_assign_data_tbl = VALUE #(

*                (
*                assignment_id = 'A001'
*                employee_id = 'E001'
*                project_id = 'P001'
*                role = 'Project Manager'
*                assignment_date = '20260101'
*                release_date = '20260630'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A002'
*                employee_id = 'E002'
*                project_id = 'P001'
*                role = 'Backend Developer'
*                assignment_date = '20260105'
*                release_date = '20260630'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A003'
*                employee_id = 'E003'
*                project_id = 'P002'
*                role = 'Business Analyst'
*                assignment_date = '20260201'
*                release_date = '20260731'
*                assignment_status = 'A' )
*
*              ( assignment_id = 'A004'
*                employee_id = 'E004'
*                project_id = 'P003'
*                role = 'Technical Lead'
*                assignment_date = '20260301'
*                release_date = '20261231'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A005'
*                employee_id = 'E005'
*                project_id = 'P003'
*                role = 'Frontend Developer'
*                assignment_date = '20260305'
*                release_date = '20261231'
*                assignment_status = 'A' )
*
*              ( assignment_id = 'A006'
*                employee_id = 'E006'
*                project_id = 'P004'
*                role = 'QA Engineer'
*                assignment_date = '20260401'
*                release_date = '20260930'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A007'
*                employee_id = 'E007'
*                project_id = 'P004'
*                role = 'SAP Consultant'
*                assignment_date = '20260405'
*                release_date = '20260930'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A008'
*                employee_id = 'E008'
*                project_id = 'P005'
*                role = 'Database Developer'
*                assignment_date = '20260501'
*                release_date = '20261130'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A009'
*                employee_id = 'E009'
*                project_id = 'P005'
*                role = 'Financial Analyst'
*                assignment_date = '20260505'
*                release_date = '20261130'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A010'
*                employee_id = 'E010'
*                project_id = 'P006'
*                role = 'UI5 Developer'
*                assignment_date = '20260115'
*                release_date = '20261015'
*                assignment_status = 'A' )
*
*              ( assignment_id = 'A011'
*                employee_id = 'E011'
*                project_id = 'P001'
*                role = 'RAP Developer'
*                assignment_date = '20260201'
*                release_date = '20260630'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A012'
*                employee_id = 'E012'
*                project_id = 'P002'
*                role = 'OData Developer'
*                assignment_date = '20260215'
*                release_date = '20260731'
*                assignment_status = 'A' )
*
*              ( assignment_id = 'A013'
*                employee_id = 'E013'
*                project_id = 'P003'
*                role = 'UI5 Developer'
*                assignment_date = '20260310'
*                release_date = '20261231'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A014'
*                employee_id = 'E014'
*                project_id = 'P004'
*                role = 'Quality Analyst'
*                assignment_date = '20260410'
*                release_date = '20260930'
*                assignment_status = 'A' )
*
*              (
*                assignment_id = 'A015'
*                employee_id = 'E015'
*                project_id = 'P006'
*                role = 'Solution Architect'
*                assignment_date = '20260120'
*                release_date = '20261015'
*                assignment_status = 'A' )

            (
                assignment_id = 'A016'
                employee_id = 'E011'
                project_id = 'P003'
                role = 'Solution Architect'
                assignment_date = '20260120'
                release_date = '20261015'
                assignment_status = 'A' )


     ).


    INSERT z11_proj_assign FROM TABLE @proj_assign_data_tbl.

    IF sy-subrc = 0.
        out->write( |Data inserted successfully...| ).
    ELSE.
        out->write( |Sorry, not inserted successfully...| ).
    ENDIF.




  ENDMETHOD.
ENDCLASS.
