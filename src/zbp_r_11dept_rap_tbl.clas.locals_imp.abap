CLASS lhc_zr_11dept_rap_tbl DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR dept
        RESULT result,
      CheckDepartment_CreationDate FOR VALIDATE ON SAVE
       keys FOR dept~CheckDepartment_CreationDate.
ENDCLASS.

CLASS lhc_zr_11dept_rap_tbl IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD CheckDepartment_CreationDate.
*  Changes By Z06-start

    READ ENTITIES OF zr_11dept_rap_tbl IN LOCAL MODE
    ENTITY dept
    FIELDS ( CreatedOn )
    WITH CORRESPONDING #( keys )
    RESULT DATA(DeptDates).

    LOOP AT DeptDates INTO DATA(DeptDate).

      IF DeptDate-CreatedOn < cl_abap_context_info=>get_system_date( ).

        APPEND VALUE #(
                %tky = DeptDate-%tky
                ) TO failed-dept.



        APPEND VALUE #(
                %tky = DeptDate-%tky
                %msg = new_message(
                  id       = 'Z11_EMP_MGMT'
                  number   = '001'
                  severity = if_abap_behv_message=>severity-error
                )
               %element-CreatedOn = if_abap_behv=>mk-on
         ) TO reported-dept.


      ENDIF.
    ENDLOOP.
  ENDMETHOD.
* Changes By Z06-End
ENDCLASS.
