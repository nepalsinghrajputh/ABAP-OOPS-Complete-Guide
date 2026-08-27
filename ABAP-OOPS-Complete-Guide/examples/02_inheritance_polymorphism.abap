REPORT z_oop_inheritance.

CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    METHODS work.
ENDCLASS.

CLASS lcl_employee IMPLEMENTATION.
  METHOD work.
    WRITE / 'Employee working'.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_manager DEFINITION INHERITING FROM lcl_employee.
  PUBLIC SECTION.
    METHODS work REDEFINITION.
ENDCLASS.

CLASS lcl_manager IMPLEMENTATION.
  METHOD work.
    WRITE / 'Manager working'.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  DATA lo_employee TYPE REF TO lcl_employee.
  lo_employee = NEW lcl_manager( ).
  lo_employee->work( ).
