CLASS z11_emp_table_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11_emp_table_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA emp_data_tbl TYPE TABLE OF z11_emp_rap_tbl.

    emp_data_tbl = VALUE #(

                  ( employee_id = 'E001'
                    first_name = 'Hektor'
                    last_name = 'Abu Sanimeh'
                    email = 'hektor.abusanimeh@example.com'
                    phone = '+4915112345001'
                    date_of_birth = '19950315'
                    gender = 'M'
                    hire_date = '20200115'
                    salary = '4500.00'
                    annual_salary = '54000.00'
                    bonus = '3000.00'
                    department_id = 'D001'
                    manager_id = 'M001'
                    employee_status = 'A' )

                  ( employee_id = 'E002'
                    first_name = 'Victor Henry'
                    last_name = 'Caminero Torres'
                    email = 'victor.torres@example.com'
                    phone = '+4915112345002'
                    date_of_birth = '19920621'
                    gender = 'M'
                    hire_date = '20210301'
                    salary = '5200.00'
                    annual_salary = '62400.00'
                    bonus = '4500.00'
                    department_id = 'D002'
                    manager_id = 'M002'
                    employee_status = 'A' )

                  ( employee_id = 'E003'
                    first_name = 'Joshua Taylor'
                    last_name = 'Dodson'
                    email = 'joshua.dodson@example.com'
                    phone = '+4915112345003'
                    date_of_birth = '19940110'
                    gender = 'M'
                    hire_date = '20190601'
                    salary = '4800.00'
                    annual_salary = '57600.00'
                    bonus = '3500.00'
                    department_id = 'D003'
                    manager_id = 'M003'
                    employee_status = 'A' )

                  ( employee_id = 'E004'
                    first_name = 'Maximilian'
                    last_name = 'Friedmann'
                    email = 'maximilian.friedmann@example.com'
                    phone = '+4915112345004'
                    date_of_birth = '19881125'
                    gender = 'M'
                    hire_date = '20180115'
                    salary = '6500.00'
                    annual_salary = '78000.00'
                    bonus = '6000.00'
                    department_id = 'D004'
                    manager_id = 'M004'
                    employee_status = 'A' )

                  ( employee_id = 'E005'
                    first_name = 'Axel Kai'
                    last_name = 'Gehlen'
                    email = 'axel.gehlen@example.com'
                    phone = '+4915112345005'
                    date_of_birth = '19900714'
                    gender = 'M'
                    hire_date = '20220701'
                    salary = '4300.00'
                    annual_salary = '51600.00'
                    bonus = '2500.00'
                    department_id = 'D005'
                    manager_id = 'M005'
                    employee_status = 'A' )

                  ( employee_id = 'E006'
                    first_name = 'Manasa'
                    last_name = 'Gottam'
                    email = 'manasa.gottam@example.com'
                    phone = '+4915112345006'
                    date_of_birth = '19960518'
                    gender = 'F'
                    hire_date = '20230101'
                    salary = '4100.00'
                    annual_salary = '49200.00'
                    bonus = '2000.00'
                    department_id = 'D006'
                    manager_id = 'M006'
                    employee_status = 'A' )

                  ( employee_id = 'E007'
                    first_name = 'Omar Majed Ismael'
                    last_name = 'Hassan'
                    email = 'omar.hassan@example.com'
                    phone = '+4915112345007'
                    date_of_birth = '19920809'
                    gender = 'M'
                    hire_date = '20200501'
                    salary = '5500.00'
                    annual_salary = '66000.00'
                    bonus = '5000.00'
                    department_id = 'D007'
                    manager_id = 'M007'
                    employee_status = 'A' )

                  ( employee_id = 'E008'
                    first_name = 'Andrei'
                    last_name = 'Sili'
                    email = 'andrei.sili@example.com'
                    phone = '+4915112345008'
                    date_of_birth = '19931120'
                    gender = 'M'
                    hire_date = '20210901'
                    salary = '4700.00'
                    annual_salary = '56400.00'
                    bonus = '3000.00'
                    department_id = 'D001'
                    manager_id = 'M001'
                    employee_status = 'A' )

                  ( employee_id = 'E009'
                    first_name = 'Imane'
                    last_name = 'Soubane'
                    email = 'imane.soubane@example.com'
                    phone = '+4915112345009'
                    date_of_birth = '19970812'
                    gender = 'F'
                    hire_date = '20220301'
                    salary = '3900.00'
                    annual_salary = '46800.00'
                    bonus = '1800.00'
                    department_id = 'D002'
                    manager_id = 'M002'
                    employee_status = 'A' )

                  ( employee_id = 'E010'
                    first_name = 'Kanokkarn'
                    last_name = 'Arpaapinan'
                    email = 'kanokkarn.arpaapinan@example.com'
                    phone = '+4915112345010'
                    date_of_birth = '19941005'
                    gender = 'F'
                    hire_date = '20210601'
                    salary = '4200.00'
                    annual_salary = '50400.00'
                    bonus = '2200.00'
                    department_id = 'D003'
                    manager_id = 'M003'
                    employee_status = 'A' )

                  ( employee_id = 'E011'
                    first_name = 'Mohebullah'
                    last_name = 'Forough'
                    email = 'mohebullah.forough@example.com'
                    phone = '+4915112345011'
                    date_of_birth = '19900120'
                    gender = 'M'
                    hire_date = '20240201'
                    salary = '5000.00'
                    annual_salary = '60000.00'
                    bonus = '4000.00'
                    department_id = 'D004'
                    manager_id = 'M004'
                    employee_status = 'A' )

                  ( employee_id = 'E012'
                    first_name = 'Izudin'
                    last_name = 'Hero'
                    email = 'izudin.hero@example.com'
                    phone = '+4915112345012'
                    date_of_birth = '19891203'
                    gender = 'M'
                    hire_date = '20190701'
                    salary = '5800.00'
                    annual_salary = '69600.00'
                    bonus = '5500.00'
                    department_id = 'D005'
                    manager_id = 'M005'
                    employee_status = 'A' )

                  ( employee_id = 'E013'
                    first_name = 'Priyanka'
                    last_name = 'Kadappanavar'
                    email = 'priyanka.kadappanavar@example.com'
                    phone = '+4915112345013'
                    date_of_birth = '19950522'
                    gender = 'F'
                    hire_date = '20220401'
                    salary = '4400.00'
                    annual_salary = '52800.00'
                    bonus = '2800.00'
                    department_id = 'D006'
                    manager_id = 'M006'
                    employee_status = 'A' )

                  ( employee_id = 'E014'
                    first_name = 'Ngoc Thi'
                    last_name = 'Thi Nguyen'
                    email = 'ngoc.nguyen@example.com'
                    phone = '+4915112345014'
                    date_of_birth = '19961211'
                    gender = 'F'
                    hire_date = '20230701'
                    salary = '4000.00'
                    annual_salary = '48000.00'
                    bonus = '2000.00'
                    department_id = 'D007'
                    manager_id = 'M007'
                    employee_status = 'A' )

                  ( employee_id = 'E015'
                    first_name = 'Christopher'
                    last_name = 'Wolfarth'
                    email = 'christopher.wolfarth@example.com'
                    phone = '+4915112345015'
                    date_of_birth = '19870630'
                    gender = 'M'
                    hire_date = '20170101'
                    salary = '7000.00'
                    annual_salary = '84000.00'
                    bonus = '7500.00'
                    department_id = 'D001'
                    manager_id = 'M001'
                    employee_status = 'A' )

    ).

    INSERT z11_emp_rap_tbl FROM TABLE @emp_data_tbl.

    IF sy-subrc = 0.
        out->write( 'Data inserted successfully...' ).
    ELSE.
        out->write( |Sorry, data is not inserted into table| ).
    ENDIF.



  ENDMETHOD.
ENDCLASS.
