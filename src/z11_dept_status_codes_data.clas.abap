CLASS z11_dept_status_codes_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11_dept_status_codes_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA dept_status TYPE TABLE of z11_dept_status.

  dept_status = VALUE #(
                    ( code_id = '100'
                    dept_code = 'A'
                    dept_exp = 'Active'
                    )

                    ( code_id = '200'
                    dept_code = 'I'
                    dept_exp = 'Inactive'
                    )


                    ( code_id = '300'
                    dept_code = 'P'
                    dept_exp = 'Planned'
                    )


                    ( code_id = '400'
                    dept_code = 'C'
                    dept_exp = 'Closed'
                    )

                    ).

    INSERT z11_dept_status FROM TABLE @dept_status.
    IF sy-subrc = 0.
        out->write( 'Data inserted' ).
    ENDIF.




  ENDMETHOD.
ENDCLASS.
