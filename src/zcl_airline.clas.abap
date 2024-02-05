class ZCL_AIRLINE definition
  public
  final
  create public .

public section.

  data GS_AIRLINE type SCARR .
  data GT_AIRLINES type TY_SCARR .

  methods GET_AIRLINE
    importing
      !IV_CARR_ID type S_CARR_ID .
  methods CONSTRUCTOR
    importing
      !IV_CARRID type S_CARR_ID .
protected section.
private section.

  methods GET_CLIENTS .
  methods GET_AIRCRAFTS .
  methods GET_AIRLINES .
ENDCLASS.



CLASS ZCL_AIRLINE IMPLEMENTATION.


  method CONSTRUCTOR.
  endmethod.


  method GET_AIRCRAFTS.
  endmethod.


  method GET_AIRLINE.

        SELECT single *
      FROM scarr
      INTO  GS_AIRLINE
      WHERE carrid EQ iv_carr_id.
*
*    IF sy-subrc NE 0.
**      RAISE EXCEPTION TYPE zcx_missing_field
**        EXPORTING
**          textid = zcx_missing_field=>USER_NOT_FOUND.
*    ENDIF.

  endmethod.


  method GET_AIRLINES.
  endmethod.


  method GET_CLIENTS.
  endmethod.
ENDCLASS.
