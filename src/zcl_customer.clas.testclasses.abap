*"* use this source file for your ABAP unit test classes
CLASS ltc_customer DEFINITION DEFERRED.
CLASS zcl_customer DEFINITION LOCAL FRIENDS ltc_customer.

CLASS ltc_customer DEFINITION FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS
.
*?﻿<asx:abap xmlns:asx="http://www.sap.com/abapxml" version="1.0">
*?<asx:values>
*?<TESTCLASS_OPTIONS>
*?<TEST_CLASS>ltc_Customer
*?</TEST_CLASS>
*?<TEST_MEMBER>f_Cut
*?</TEST_MEMBER>
*?<OBJECT_UNDER_TEST>ZCL_CUSTOMER
*?</OBJECT_UNDER_TEST>
*?<OBJECT_IS_LOCAL/>
*?<GENERATE_FIXTURE>X
*?</GENERATE_FIXTURE>
*?<GENERATE_CLASS_FIXTURE>X
*?</GENERATE_CLASS_FIXTURE>
*?<GENERATE_INVOCATION>X
*?</GENERATE_INVOCATION>
*?<GENERATE_ASSERT_EQUAL>X
*?</GENERATE_ASSERT_EQUAL>
*?</TESTCLASS_OPTIONS>
*?</asx:values>
*?</asx:abap>
  PUBLIC SECTION.
    "Define a method for each test case
    METHODS:
      _01_check_new_c_fail_name FOR TESTING,
      _02_check_new_c_fail_street FOR TESTING,
      _03_check_new_c_fail_postbox FOR TESTING,
      _04_check_new_c_fail_postcode FOR TESTING,
      _05_check_new_c_fail_city FOR TESTING,
      _06_check_new_c_fail_country FOR TESTING,
      _07_check_new_c_fail_email FOR TESTING,
      _08_check_new_c_success FOR TESTING,
      _01_get_existing_customer FOR TESTING,
      _02_get_existing_c_wrong_id FOR TESTING,
      _01_save_customer FOR TESTING
      .
  PRIVATE SECTION.
    DATA:
      f_cut TYPE REF TO zcl_customer.  "class under test
    CLASS-DATA: environment TYPE REF TO if_osql_test_environment.

    CLASS-METHODS: class_setup.
    CLASS-METHODS: class_teardown.
    METHODS: setup.
    METHODS: teardown.

    DATA: mt_scustom_data TYPE STANDARD TABLE OF scustom.
ENDCLASS.       "ltc_Customer


CLASS ltc_customer IMPLEMENTATION.

  METHOD class_setup.
    "Set up the class we use to test DOC's
    environment = cl_osql_test_environment=>create( i_dependency_list = VALUE #( ( 'SCUSTOM' ) ) ).


  ENDMETHOD.


  METHOD class_teardown.

    environment->destroy( ).

  ENDMETHOD.


  METHOD setup.

    DATA iv_new_customer TYPE boolean.
    DATA is_customer TYPE scustom.
    DATA iv_id TYPE s_customer.

    mt_scustom_data = VALUE #(
      (	mandt = 100 id = 1 name = 'TEST USER 1' form = 'Mister' street = 'TEST STREET 1' postbox = '1' postcode = '1' city = 'CITY 1' country = 'BE' custtype = 'P' langu = 'N' email = 'test1@test.com' )
      ( mandt = 100 id = 2 name = 'TEST USER 2' form = 'Mister' street = 'TEST STREET 2' postbox = '2' postcode = '2' city = 'CITY 2' country = 'BE' custtype = 'P' langu = 'N' email = 'test2@test.com' )
      ( mandt = 100 id = 3 name = 'TEST USER 3' form = 'Mister' street = 'TEST STREET 3' postbox = '3' postcode = '3' city = 'CITY 3' country = 'BE' custtype = 'P' langu = 'N' email = 'test3@test.com' )
      ( mandt = 100 id = 4 name = 'TEST USER 4' form = 'Mister' street = 'TEST STREET 4' postbox = '4' postcode = '4' city = 'CITY 4' country = 'BE' custtype = 'P' langu = 'N' email = 'test4@test.com' )
      ( mandt = 100 id = 5 name = 'TEST USER 5' form = 'Mister' street = 'TEST STREET 5' postbox = '5' postcode = '5' city = 'CITY 5' country = 'BE' custtype = 'P' langu = 'N' email = 'test5@test.com' )
      ( mandt = 100 id = 6 name = 'TEST USER 6' form = 'Mister' street = 'TEST STREET 6' postbox = '6' postcode = '6' city = 'CITY 6' country = 'BE' custtype = 'P' langu = 'N' email = 'test6@test.com' )
      ( mandt = 100 id = 7 name = 'TEST USER 7' form = 'Mister' street = 'TEST STREET 7' postbox = '7' postcode = '7' city = 'CITY 7' country = 'BE' custtype = 'P' langu = 'N' email = 'test7@test.com' )
      ( mandt = 100 id = 8 name = 'TEST USER 8' form = 'Mister' street = 'TEST STREET 8' postbox = '8' postcode = '8' city = 'CITY 8' country = 'BE' custtype = 'P' langu = 'N' email = 'test8@test.com' )
      ( mandt = 100 id = 9 name = 'TEST USER 9' form = 'Mister' street = 'TEST STREET 9' postbox = '9' postcode = '9' city = 'CITY 9' country = 'BE' custtype = 'P' langu = 'N' email = 'test9@test.com' )
      ( mandt = 100 id = 10 name = 'TEST USER 10' form = 'Mister' street = 'TEST STREET 10' postbox = '10' postcode = '10' city = 'CITY 10' country = 'BE' custtype = 'P' langu = 'N' email = 'test10@test.com' )
      ( mandt = 100 id = 11 name = 'TEST USER 11' form = 'Mister' street = 'TEST STREET 11' postbox = '11' postcode = '11' city = 'CITY 11' country = 'BE' custtype = 'P' langu = 'N' email = 'test11@test.com' )
      ( mandt = 100 id = 12 name = 'TEST USER 12' form = 'Mister' street = 'TEST STREET 12' postbox = '12' postcode = '12' city = 'CITY 12' country = 'BE' custtype = 'P' langu = 'N' email = 'test12@test.com' )
    ).

    environment->insert_test_data( mt_scustom_data ).
    CREATE OBJECT f_cut
      EXPORTING
        iv_new_customer = ''
*       IS_CUSTOMER     = is_Customer
        iv_id           = 1.
  ENDMETHOD.


  METHOD teardown.

    environment->clear_doubles( ).

  ENDMETHOD.
  METHOD _01_check_new_c_fail_name.

    "GIVEN
    DATA: is_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .
    is_customer = VALUE #( street = 'Groenstraat' postbox = '27' postcode = '1702' city = 'Groot-Bijgaarden' country = 'BE' custtype = 'P' langu = 'N' email = 'nico.nurski@expertum.net' ).
    "WHEN
    TRY.
        f_cut->check_new_customer( is_customer = is_customer ).
        cl_abap_unit_assert=>fail( 'No error was thrown' ).
*    CATCH zcx_missing_field. " Error
      CATCH zcx_missing_field INTO go_exception.
        lv_message = go_exception->get_text( ).
        "THEN
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = lv_message                                     " Data object with current value
            exp                  = '&NAME& cannot be empty'                         " Data object with expected type                                     " Condition was not met
        ).
    ENDTRY.
  ENDMETHOD.
  METHOD _02_check_new_c_fail_street.

    "GIVEN
    DATA: is_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .
    is_customer = VALUE #( name = 'NICO' postbox = '27' postcode = '1702' city = 'Groot-Bijgaarden' country = 'BE' custtype = 'P' langu = 'N' email = 'nico.nurski@expertum.net' ).
    "WHEN
    TRY.
        f_cut->check_new_customer( is_customer = is_customer ).
        cl_abap_unit_assert=>fail( 'No error was thrown' ).
*    CATCH zcx_missing_field. " Error
      CATCH zcx_missing_field INTO go_exception.
        lv_message = go_exception->get_text( ).
        "THEN
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = lv_message                                     " Data object with current value
            exp                  = '&STREET& cannot be empty'                         " Data object with expected type                                     " Condition was not met
        ).
    ENDTRY.
  ENDMETHOD.
  METHOD _03_check_new_c_fail_postbox.

    "GIVEN
    DATA: is_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .
    is_customer = VALUE #( name = 'NICO' street = 'Groenstraat' postcode = '1702' city = 'Groot-Bijgaarden' country = 'BE' custtype = 'P' langu = 'N' email = 'nico.nurski@expertum.net' ).
    "WHEN
    TRY.
        f_cut->check_new_customer( is_customer = is_customer ).
        cl_abap_unit_assert=>fail( 'No error was thrown' ).
*    CATCH zcx_missing_field. " Error
      CATCH zcx_missing_field INTO go_exception.
        lv_message = go_exception->get_text( ).
        "THEN
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = lv_message                                     " Data object with current value
            exp                  = '&POSTBOX& cannot be empty'                         " Data object with expected type                                     " Condition was not met
        ).
    ENDTRY.
  ENDMETHOD.
  METHOD _04_check_new_c_fail_postcode.

    "GIVEN
    DATA: is_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .
    is_customer = VALUE #( name = 'NICO' street = 'Groenstraat' postbox = '5' city = 'Groot-Bijgaarden' country = 'BE' custtype = 'P' langu = 'N' email = 'nico.nurski@expertum.net' ).
    "WHEN
    TRY.
        f_cut->check_new_customer( is_customer = is_customer ).
        cl_abap_unit_assert=>fail( 'No error was thrown' ).
*    CATCH zcx_missing_field. " Error
      CATCH zcx_missing_field INTO go_exception.
        lv_message = go_exception->get_text( ).
        "THEN
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = lv_message                                     " Data object with current value
            exp                  = '&POSTCODE& cannot be empty'                         " Data object with expected type                                     " Condition was not met
        ).
    ENDTRY.
  ENDMETHOD.
  METHOD _05_check_new_c_fail_city.

    "GIVEN
    DATA: is_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .
    is_customer = VALUE #( name = 'NICO' street = 'Groenstraat' postbox = '5' postcode = '1702' country = 'BE' custtype = 'P' langu = 'N' email = 'nico.nurski@expertum.net' ).
    "WHEN
    TRY.
        f_cut->check_new_customer( is_customer = is_customer ).
        cl_abap_unit_assert=>fail( 'No error was thrown' ).
*    CATCH zcx_missing_field. " Error
      CATCH zcx_missing_field INTO go_exception.
        lv_message = go_exception->get_text( ).
        "THEN
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = lv_message                                     " Data object with current value
            exp                  = '&CITY& cannot be empty'                         " Data object with expected type                                     " Condition was not met
        ).
    ENDTRY.
  ENDMETHOD.
  METHOD _06_check_new_c_fail_country.

    "GIVEN
    DATA: is_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .
    is_customer = VALUE #( name = 'NICO' street = 'Groenstraat' postbox = '5' postcode = '1702' city = 'GROOT-BIJGAARDEN' custtype = 'P' langu = 'N' email = 'nico.nurski@expertum.net' ).
    "WHEN
    TRY.
        f_cut->check_new_customer( is_customer = is_customer ).
        cl_abap_unit_assert=>fail( 'No error was thrown' ).
*    CATCH zcx_missing_field. " Error
      CATCH zcx_missing_field INTO go_exception.
        lv_message = go_exception->get_text( ).
        "THEN
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = lv_message                                     " Data object with current value
            exp                  = '&COUNTRY& cannot be empty'                         " Data object with expected type                                     " Condition was not met
        ).
    ENDTRY.
  ENDMETHOD.
  METHOD _07_check_new_c_fail_email.

    "GIVEN
    DATA: is_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .
    is_customer = VALUE #( name = 'NICO' street = 'Groenstraat' postbox = '5' postcode = '1702' city = 'GROOT-BIJGAARDEN' country = 'BE' custtype = 'P' langu = 'N' ).
    "WHEN
    TRY.
        f_cut->check_new_customer( is_customer = is_customer ).
        cl_abap_unit_assert=>fail( 'No error was thrown' ).
*    CATCH zcx_missing_field. " Error
      CATCH zcx_missing_field INTO go_exception.
        lv_message = go_exception->get_text( ).
        "THEN
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = lv_message                                     " Data object with current value
            exp                  = '&EMAIL& cannot be empty'                         " Data object with expected type                                     " Condition was not met
        ).
    ENDTRY.
  ENDMETHOD.
  METHOD _08_check_new_c_success.

    "GIVEN
    DATA: is_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .
    is_customer = VALUE #( name = 'NICO'  street = 'Groenstraat' postbox = '5' postcode = '1702' city = 'GROOT-BIJGAARDEN' country = 'BE' custtype = 'P' langu = 'N' email = 'nico.nurski@expertum.net' ).
    "WHEN
    TRY.
        f_cut->check_new_customer( is_customer = is_customer ).
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  =  1                                     " Data object with current value
            exp                  =  1                                      " Data object with expected type

        ).
*    CATCH zcx_missing_field. " Error
      CATCH zcx_missing_field INTO go_exception.
        cl_abap_unit_assert=>fail( ).
    ENDTRY.
  ENDMETHOD.
  METHOD _01_get_existing_customer.
    "GIVEN:
    DATA: lv_id        TYPE s_customer,
          ls_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field
          .

    ls_customer = VALUE #( mandt = 100 id = 4 name = 'TEST USER 4' form = 'Mister' street = 'TEST STREET 4' postbox = '4' postcode = '4' city = 'CITY 4' country = 'BE' custtype = 'P' langu = 'N' email = 'test4@test.com' ).
    lv_id = 5.
    "WHEN
    TRY.
        f_cut->get_existing_customer( iv_id = lv_id ).
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = f_cut->gs_customer                                       " Data object with current value
            exp                  = ls_customer                                       " Data object with expected type
        ).
      CATCH zcx_missing_field INTO go_exception.
        cl_abap_unit_assert=>fail( ).
    ENDTRY.
  ENDMETHOD.
  METHOD _02_get_existing_c_wrong_id.
    "GIVEN:
    DATA: lv_id        TYPE s_customer,
          ls_customer  TYPE scustom,
          go_exception TYPE REF TO zcx_missing_field,
          lv_message   TYPE string
          .

    "ls_customer = VALUE #( mandt = 100 id = 4 name = 'TEST USER 4' form = 'Mister' street = 'TEST STREET 4' postbox = '4' postcode = '4' city = 'CITY 4' country = 'BE' custtype = 'P' langu = 'N' email = 'test4@test.com' ).
    lv_id = 8522.
    "WHEN
    TRY.
        f_cut->get_existing_customer( iv_id = lv_id ).
        cl_abap_unit_assert=>fail( 'No error was thrown' ).
      CATCH zcx_missing_field INTO go_exception.
        lv_message = go_exception->get_longtext( ).
        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  = lv_message                                       " Data object with current value
            exp                  = 'ID &00008522& is not correct.'                         " Data object with expected type                                       " Condition was not met
        ).
    ENDTRY.
  ENDMETHOD.
  METHOD _01_save_customer.
    "GIVEN
    DATA: ls_new_customer      TYPE scustom,
          ls_to_check_customer TYPE scustom,
          go_exception         TYPE REF TO zcx_missing_field
          .
    ls_new_customer = VALUE #( mandt = 100 name = 'NICO'  street = 'Groenstraat' postbox = '5' postcode = '1702' city = 'GROOT-BIJGAARDEN' country = 'BE' custtype = 'P' langu = 'N' email = 'nico.nurski@expertum.net' ).

    "WHEN
    TRY.
        f_cut->gv_new_customer = abap_true.
        MOVE-CORRESPONDING ls_new_customer TO f_cut->gs_customer.
        f_cut->save_customer( ).
        MOVE-CORRESPONDING f_cut->gs_customer TO ls_to_check_customer.
        f_cut->get_existing_customer( f_cut->gs_customer-id ).

        cl_abap_unit_assert=>assert_equals(
          EXPORTING
            act                  =   f_cut->gs_customer                                     " Data object with current value
            exp                  =   ls_to_check_customer                                     " Data object with expected type                                      " Condition was not met
        ).
      CATCH zcx_missing_field INTO go_exception.
        cl_abap_unit_assert=>fail( ).
    ENDTRY.

  ENDMETHOD.
ENDCLASS.
