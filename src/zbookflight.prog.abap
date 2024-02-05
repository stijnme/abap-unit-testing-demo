*“!---------------------------------------------------------------------*
*“! Report ZBOOKFLIGHT
*“!---------------------------------------------------------------------*
*“! Developer      : XP/MCE (program) & XP/NNU (classes)
*“! Date (created) : 18.10.2023
*“! Change Request :
*“! Modification   :
*“! Purpose        :
*“!
*“!---------------------------------------------------------------------*
*“! MODIFICATION REPORT:
*“! --------------------
*“! #001 xx.xx.xxx - XP/xxx xxxxxxxx :
*“!---------------------------------------------------------------------*

REPORT zbookflight.

DATA lt_customer TYPE TABLE OF scustom.

SELECTION-SCREEN BEGIN OF BLOCK search_block WITH FRAME TITLE TEXT-002.
  PARAMETERS: rad_ex  RADIOBUTTON GROUP rgb USER-COMMAND cmd_rd DEFAULT 'X',
              rad_new RADIOBUTTON GROUP rgb.
SELECTION-SCREEN END OF BLOCK search_block.

SELECTION-SCREEN BEGIN OF BLOCK customer_id WITH FRAME TITLE TEXT-001.
  PARAMETERS: p_id     TYPE s_customer MODIF ID sc1. "OBLIGATORY.
SELECTION-SCREEN END OF BLOCK customer_id.

*Selection screen 2
SELECTION-SCREEN BEGIN OF BLOCK customid_block WITH FRAME TITLE TEXT-003.
  PARAMETERS: p_name   TYPE s_custname MODIF ID sc2, "OBLIGATORY,
              p_form   TYPE s_form MODIF ID sc2,
              p_street TYPE  s_street MODIF ID sc2, "OBLIGATORY,
              p_pstbx  TYPE s_postbox MODIF ID sc2, "OBLIGATORY,
              p_pstcd  TYPE  postcode MODIF ID sc2, "OBLIGATORY,
              p_city   TYPE  city MODIF ID sc2, "OBLIGATORY,
              p_cntry	 TYPE s_country MODIF ID sc2, "OBLIGATORY,
              p_region TYPE  s_region MODIF ID sc2,
              p_teleph TYPE s_phoneno MODIF ID sc2,
              p_cust   TYPE s_custtype MODIF ID sc2,
              p_dscnt  TYPE s_discount MODIF ID sc2,
              p_langu	 TYPE spras MODIF ID sc2,
              p_email	 TYPE s_email MODIF ID sc2, "OBLIGATORY,
              p_webusr TYPE s_webname MODIF ID sc2.
SELECTION-SCREEN END OF BLOCK customid_block.

AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    IF rad_ex = 'X' AND screen-group1 = 'SC2'.
      screen-active = 0.
      MODIFY SCREEN.
    ELSEIF rad_new = 'X' AND screen-group1 = 'SC1'.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

START-OF-SELECTION.
  IF rad_ex = 'X'.
    PERFORM update_customer.
  ELSE.
    PERFORM create_customer.
  ENDIF.

FORM update_customer.
  DATA(go_customer) = NEW zcl_customer( iv_new_customer = abap_false iv_id = p_id ).
ENDFORM.

FORM create_customer.
  APPEND INITIAL LINE TO lt_customer ASSIGNING FIELD-SYMBOL(<fs_customer>).
  <fs_customer>-name = p_name.
  <fs_customer>-street = p_street.
  <fs_customer>-postbox = p_pstbx.
  <fs_customer>-postcode = p_pstcd.
  <fs_customer>-city = p_city.
  <fs_customer>-country = p_cntry.
  <fs_customer>-region = p_region.
  <fs_customer>-telephone = p_teleph.
  <fs_customer>-custtype = p_cust.
  <fs_customer>-discount = p_dscnt.
  <fs_customer>-langu = p_langu.
  <fs_customer>-email = p_email.
  <fs_customer>-webuser = p_webusr.

  DATA(go_customer) = NEW zcl_customer( iv_new_customer = abap_true is_customer = <fs_customer> ).

  go_customer->save_customer( ).
  "go_booking->create_new_booking( EXPORTING io_customer = go_customer )
ENDFORM.
