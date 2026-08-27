REPORT z_oop_exception.

CLASS lcx_invalid_amount DEFINITION
  INHERITING FROM cx_static_check.
ENDCLASS.

CLASS lcx_invalid_amount IMPLEMENTATION.
ENDCLASS.

CLASS lcl_payment DEFINITION.
  PUBLIC SECTION.
    METHODS pay
      IMPORTING iv_amount TYPE decfloat34
      RAISING lcx_invalid_amount.
ENDCLASS.

CLASS lcl_payment IMPLEMENTATION.
  METHOD pay.
    IF iv_amount <= 0.
      RAISE EXCEPTION TYPE lcx_invalid_amount.
    ENDIF.

    WRITE / |Paid: { iv_amount }|.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  TRY.
      NEW lcl_payment( )->pay( iv_amount = 0 ).
    CATCH lcx_invalid_amount.
      WRITE / 'Invalid amount'.
  ENDTRY.
