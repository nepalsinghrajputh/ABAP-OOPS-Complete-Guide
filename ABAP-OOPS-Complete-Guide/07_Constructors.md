# 07 - Constructors

## Instance constructor

The special method `CONSTRUCTOR` initializes a newly created object.

```abap
CLASS zcl_employee DEFINITION.
  PUBLIC SECTION.
    METHODS constructor IMPORTING iv_name TYPE string.
  PRIVATE SECTION.
    DATA mv_name TYPE string.
ENDCLASS.

CLASS zcl_employee IMPLEMENTATION.
  METHOD constructor.
    mv_name = iv_name.
  ENDMETHOD.
ENDCLASS.

DATA(lo_emp) = NEW zcl_employee( iv_name = 'NEPAL' ).
```

## Static constructor

`CLASS_CONSTRUCTOR` initializes class-level state.

## Comparison

| CONSTRUCTOR | CLASS_CONSTRUCTOR |
|---|---|
| Instance initialization | Class initialization |
| Runs for object creation | Runs once for class initialization in an internal session |
| Initializes instance state | Initializes static/class state |

## Constructor vs normal method

| Constructor | Normal method |
|---|---|
| Automatic | Explicit call |
| Initializes object | Performs requested behavior |
| Special name | Developer-defined name |
