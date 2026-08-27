REPORT z_oop_interface.

INTERFACE lif_payment.
  METHODS pay IMPORTING iv_amount TYPE decfloat34.
ENDINTERFACE.

CLASS lcl_card DEFINITION.
  PUBLIC SECTION.
    INTERFACES lif_payment.
ENDCLASS.

CLASS lcl_card IMPLEMENTATION.
  METHOD lif_payment~pay.
    WRITE / |Card payment: { iv_amount }|.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_bank DEFINITION.
  PUBLIC SECTION.
    INTERFACES lif_payment.
ENDCLASS.

CLASS lcl_bank IMPLEMENTATION.
  METHOD lif_payment~pay.
    WRITE / |Bank payment: { iv_amount }|.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  DATA lo_payment TYPE REF TO lif_payment.

  lo_payment = NEW lcl_card( ).
  lo_payment->pay( iv_amount = 1000 ).

  lo_payment = NEW lcl_bank( ).
  lo_payment->pay( iv_amount = 2000 ).
