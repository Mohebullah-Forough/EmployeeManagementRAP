CLASS zcl_06_gender_value_help DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
* Important Interface for implementing Custom entities
    INTERFACES if_rap_query_provider .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_gender_value_help IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

  DATA lt_gender TYPE STANDARD TABLE OF zi_gender_value_help WITH EMPTY KEY.

  lt_gender = VALUE #(
                ( GenderCode = 'F'
                GenderText = 'Female' )
               ( GenderCode = 'M'
                GenderText = 'Male' )
                ( GenderCode = 'N'
                GenderText = 'Not Disclosed' )
              ).

*   io_response is the method to maintain paging or total no of Records and set_data = to setvalues data for cds
* Handle sorting & paging
DATA(lt_sort) = io_request->get_sort_elements( ).
DATA(lo_paging) = io_request->get_paging( ).

IF io_request->is_data_requested( ).
io_response->set_data( lt_gender ).
ENDIF.

IF io_request->is_total_numb_of_rec_requested( ).

io_response->set_total_number_of_records(
                          lines( lt_gender )
                          ).
ENDIF.
*io_response->set_total_number_of_records( 3 ).


  ENDMETHOD.
ENDCLASS.
