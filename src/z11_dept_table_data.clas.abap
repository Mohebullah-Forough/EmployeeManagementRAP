CLASS z11_dept_table_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11_dept_table_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA dept_table_data TYPE TABLE of z11_dept_rap_tbl.

  dept_table_data = VALUE #(
                    ( department_id = 'D001'
                    department_name = 'IT'
                    description = 'IT Department'
                    location = 'Heidelberg'
                    manager_id = 'M001'
                   created_on = '20200302'
                    status = 'A'
                    )

                    ( department_id = 'D002'
                    department_name = 'HR'
                    description = 'HR Department'
                    location = 'Mannheim'
                    manager_id = 'M002'
                   created_on = '20190302'
                    status = 'A'
                    )

                    ( department_id = 'D003'
                    department_name = 'Finance and Accounting'
                    description = 'Finance & Accounting Department'
                    location = 'Mosbach'
                    manager_id = 'M003'
                   created_on = '20210402'
                    status = 'A'
                    )

                    ( department_id = 'D004'
                    department_name = 'Sales and Marketing'
                    description = 'Sales & Marketing Department'
                    location = 'Heilbronn'
                    manager_id = 'M004'
                   created_on = '20180502'
                    status = 'A'
                    )

                    ( department_id = 'D005'
                    department_name = 'Quality Assurance'
                    description = 'Quality Assurance Department'
                    location = 'Stuttgart'
                    manager_id = 'M005'
                   created_on = '20180502'
                    status = 'A'
                    )

                     ( department_id = 'D006'
                    department_name = 'Quality Assurance'
                    description = 'Quality Assurance Department'
                    location = 'Stuttgart'
                    manager_id = 'M005'
                   created_on = '20180502'
                    status = 'A'
                    )

                     ( department_id = 'D007'
                    department_name = 'Administration'
                    description = 'Administration Department'
                    location = 'Berlin'
                    manager_id = 'M006'
                   created_on = '20160502'
                    status = 'A'
                    )

  ).



    INSERT z11_dept_rap_tbl FROM TABLE @dept_table_data.
    IF sy-subrc = 0.
     out->write( |Data Inserted Successfully...| ).
    ELSE.
        out->write( 'Data not inserted into table...' ).
   ENDIF.



  ENDMETHOD.
ENDCLASS.
