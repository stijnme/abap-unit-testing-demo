class ZCL_CUSTOMER definition
  public
  final
  create public .

public section.

  methods CONSTRUCTOR
    importing
      !IV_NEW_CUSTOMER type BOOLEAN
      !IS_CUSTOMER type SCUSTOM optional
      !IV_ID type S_CUSTOMER optional
    raising
      ZCX_MISSING_FIELD .
  methods GET_CUSTOMER_FIELD
    importing
      !IV_FIELD type STRING
    returning
      value(RV_VALUE) type STRING
    raising
      ZCX_MISSING_FIELD .
  methods SAVE_CUSTOMER
    raising
      ZCX_MISSING_FIELD .
  methods GET_BOOKING_HISTORY .
protected section.
private section.

  data GS_CUSTOMER type SCUSTOM .
  data GV_NEW_CUSTOMER type BOOLEAN .
  class-data GC_FIELD_NAME type STRING value 'NAME' ##NO_TEXT.
  class-data GC_FIELD_STREET type STRING value 'STREET' ##NO_TEXT.
  class-data GC_FIELD_POSTBOX type STRING value 'POSTBOX' ##NO_TEXT.
  class-data GC_FIELD_POSTCODE type STRING value 'POSTCODE' ##NO_TEXT.
  class-data GC_FIELD_CITY type STRING value 'CITY' ##NO_TEXT.
  class-data GC_FIELD_COUNTRY type STRING value 'COUNTRY' ##NO_TEXT.
  class-data GC_FIELD_EMAIL type STRING value 'EMAIL' ##NO_TEXT.

  methods CHECK_NEW_CUSTOMER
    importing
      !IS_CUSTOMER type SCUSTOM
    raising
      ZCX_MISSING_FIELD .
*    raising
*      ZCX_MISSING_FIELD .
*    raising
*      ZCX_MISSING_FIELD .
  methods GET_EXISTING_CUSTOMER
    importing
      !IV_ID type S_CUSTOMER
    raising
      ZCX_MISSING_FIELD .
ENDCLASS.



CLASS ZCL_CUSTOMER IMPLEMENTATION.


  METHOD check_new_customer.

    FIELD-SYMBOLS: <lv_field> TYPE any.

    DATA: lr_descr_struc TYPE REF TO data,
          lo_structdescr TYPE REF TO cl_abap_structdescr,
          ls_error_text  TYPE scx_t100key.

    CLEAR: lr_descr_struc, lo_structdescr.
    CREATE DATA lr_descr_struc LIKE is_customer. " <- any type
    lo_structdescr ?= cl_abap_structdescr=>describe_by_data_ref( p_data_ref = lr_descr_struc ).
    LOOP AT lo_structdescr->components ASSIGNING FIELD-SYMBOL(<lv_component>).
      CLEAR: ls_error_text.
      ASSIGN COMPONENT <lv_component>-name OF STRUCTURE is_customer TO <lv_field>.
      CASE <lv_component>-name.
        WHEN gc_field_name.
          IF <lv_field> IS INITIAL.
            ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
            ls_error_text-msgno = 1.
            ls_error_text-attr1 = <lv_component>-name.
            RAISE EXCEPTION TYPE zcx_missing_field
              EXPORTING
                textid = ls_error_text.
          ENDIF.
        WHEN gc_field_street.
          IF <lv_field> IS INITIAL.
            ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
            ls_error_text-msgno = 1.
            ls_error_text-attr1 = <lv_component>-name.
            RAISE EXCEPTION TYPE zcx_missing_field
              EXPORTING
                textid = ls_error_text.
          ENDIF.
        WHEN gc_field_postbox.
          IF <lv_field> IS INITIAL.
            ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
            ls_error_text-msgno = 1.
            ls_error_text-attr1 = <lv_component>-name.
            RAISE EXCEPTION TYPE zcx_missing_field
              EXPORTING
                textid = ls_error_text.
          ENDIF.
        WHEN gc_field_postcode.
          IF <lv_field> IS INITIAL.
            ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
            ls_error_text-msgno = 1.
            ls_error_text-attr1 = <lv_component>-name.
            RAISE EXCEPTION TYPE zcx_missing_field
              EXPORTING
                textid = ls_error_text.
          ENDIF.
        WHEN gc_field_city.
          IF <lv_field> IS INITIAL.
            ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
            ls_error_text-msgno = 1.
            ls_error_text-attr1 = <lv_component>-name.
            RAISE EXCEPTION TYPE zcx_missing_field
              EXPORTING
                textid = ls_error_text.
          ENDIF.
        WHEN gc_field_country.
          IF <lv_field> IS INITIAL.
            ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
            ls_error_text-msgno = 1.
            ls_error_text-attr1 = <lv_component>-name.
            RAISE EXCEPTION TYPE zcx_missing_field
              EXPORTING
                textid = ls_error_text.
          ENDIF.
        WHEN gc_field_email.
          IF <lv_field> IS INITIAL.
            ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
            ls_error_text-msgno = 1.
            ls_error_text-attr1 = <lv_component>-name.
            RAISE EXCEPTION TYPE zcx_missing_field
              EXPORTING
                textid = ls_error_text.
          ENDIF.
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.


  METHOD constructor.
    DATA: go_obj TYPE REF TO zcx_missing_field.
    gv_new_customer = iv_new_customer.
    IF gv_new_customer EQ abap_true. "Create a new customer, do checks
      TRY.
          check_new_customer( is_customer ).
          MOVE-CORRESPONDING is_customer TO gs_customer.
        CATCH zcx_missing_field INTO go_obj.
          MESSAGE go_obj TYPE 'E'.
      ENDTRY.
    ELSE. "Get existing customer from db with the passed id
      TRY.
          get_existing_customer( iv_id ).
        CATCH zcx_missing_field INTO go_obj.
          MESSAGE go_obj TYPE 'E'.
      ENDTRY.
    ENDIF.
  ENDMETHOD.


  METHOD get_customer_field.
    FIELD-SYMBOLS: <lv_field> TYPE any.

    DATA: lr_descr_struc TYPE REF TO data,
          lo_structdescr TYPE REF TO cl_abap_structdescr,
          ls_error_text  TYPE scx_t100key.

    CLEAR: lr_descr_struc, lo_structdescr.
    CREATE DATA lr_descr_struc LIKE gs_customer. " <- any type
    lo_structdescr ?= cl_abap_structdescr=>describe_by_data_ref( p_data_ref = lr_descr_struc ).

    READ TABLE lo_structdescr->components WITH KEY name = iv_field ASSIGNING FIELD-SYMBOL(<fs_component>).
    IF sy-subrc EQ 0. "the field exists
      ASSIGN COMPONENT <fs_component>-name OF STRUCTURE gs_customer TO <lv_field>.
      rv_value = <lv_field>.
    ELSE. "field does not exist, return error exception
      ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
      ls_error_text-msgno = 0.
      ls_error_text-attr1 = iv_field.
      RAISE EXCEPTION TYPE zcx_missing_field
        EXPORTING
          textid = ls_error_text.
    ENDIF.
  ENDMETHOD.


  method GET_EXISTING_CUSTOMER.
    DATA: ls_error_text  TYPE scx_t100key.

    SELECT SINGLE *
      FROM scustom
      INTO CORRESPONDING FIELDS OF gs_customer
      WHERE id EQ iv_id.

    IF sy-subrc NE 0.
      ls_error_text-msgid = 'ZMSG_UNIT_TEST'.
      ls_error_text-msgno = 002.
      ls_error_text-attr1 = iv_id.
      RAISE EXCEPTION TYPE zcx_missing_field
        EXPORTING
          textid = ls_error_text
      .
    ENDIF.
  endmethod.


  METHOD save_customer.
    IF gv_new_customer EQ abap_true.
      "GET LATEST ID
      SELECT MAX( id ) FROM scustom INTO @DATA(lv_count).
      IF sy-subrc EQ 0.
        lv_count = lv_count + 1.
        gs_customer-id = lv_count.
      ENDIF.
      INSERT scustom FROM gs_customer.


      IF sy-subrc NE 0.
        CASE sy-subrc.
          WHEN 2.
*            RAISE EXCEPTION TYPE zcx_missing_field
*              EXPORTING
*                textid = zcx_missing_field=>insert_fail_2.
          WHEN 4.
*            RAISE EXCEPTION TYPE zcx_missing_field
*              EXPORTING
*                textid = zcx_missing_field=>insert_fail_4.
        ENDCASE.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  method GET_BOOKING_HISTORY.
    "Gaan selecteren van cds ??
  endmethod.
ENDCLASS.
