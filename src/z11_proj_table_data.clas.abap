CLASS z11_proj_table_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11_proj_table_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA proj_data_tbl TYPE TABLE OF z11_proj_rap_tbl.

  proj_data_tbl = VALUE #(
                ( project_id = 'P001'
    project_name = 'Employee Management System'
    description = 'Development of an employee management application using SAP RAP and Fiori.'
    start_date = '20260101'
    end_date = '20260630'
    budget = '85000.00'
    currencycode = 'EUR'
    project_status = 'A' )

  ( project_id = 'P002'
    project_name = 'Department Management'
    description = 'Development of a centralized department management system.'
    start_date = '20260201'
    end_date = '20260731'
    budget = '45000.00'
    currencycode = 'EUR'
    project_status = 'A' )

  ( project_id = 'P003'
    project_name = 'Customer Portal'
    description = 'Creation of a customer self-service portal with SAP integration.'
    start_date = '20260301'
    end_date = '20261231'
    budget = '120000.00'
    currencycode = 'EUR'
    project_status = 'A' )

  ( project_id = 'P004'
    project_name = 'Inventory Management'
    description = 'Implementation of an inventory tracking and warehouse management application.'
    start_date = '20260401'
    end_date = '20260930'
    budget = '95000.00'
    currencycode = 'EUR'
    project_status = 'P' )

  ( project_id = 'P005'
    project_name = 'Financial Reporting System'
    description = 'Development of an automated financial reporting and analytics solution.'
    start_date = '20260501'
    end_date = '20261130'
    budget = '75000.00'
    currencycode = 'EUR'
    project_status = 'P' )

  ( project_id = 'P006'
    project_name = 'HR Recruitment Portal'
    description = 'Development of an online recruitment and applicant management platform.'
    start_date = '20260115'
    end_date = '20261015'
    budget = '60000.00'
    currencycode = 'EUR'
    project_status = 'C' )

  ).

  INSERT z11_proj_rap_tbl FROM TABLE @proj_data_tbl.
  IF sy-subrc = 0.
    out->write( 'Data inserted successfully...' ).
  ELSE.
    out->write( 'Sorry data is not inserted successfully...' ).
  ENDIF.




  ENDMETHOD.
ENDCLASS.
