REPORT z_oop_basic_class.

CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    METHODS constructor IMPORTING iv_name TYPE string.
    METHODS display.
  PRIVATE SECTION.
    DATA mv_name TYPE string.
ENDCLASS.

CLASS lcl_employee IMPLEMENTATION.
  METHOD constructor.
    mv_name = iv_name.
  ENDMETHOD.

  METHOD display.
    WRITE / |Employee: { mv_name }|.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  DATA(lo_employee) = NEW lcl_employee( iv_name = 'NEPAL' ).
  lo_employee->display( ).
