# 02 - Classes and Objects

## Class
A class is a blueprint defining data and behavior.

```abap
CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    METHODS display.
ENDCLASS.

CLASS lcl_employee IMPLEMENTATION.
  METHOD display.
    WRITE / 'Employee displayed'.
  ENDMETHOD.
ENDCLASS.
```

## Object
An object is a runtime instance.

Modern syntax:
```abap
DATA(lo_employee) = NEW lcl_employee( ).
```

Classic syntax:
```abap
DATA lo_employee TYPE REF TO lcl_employee.
CREATE OBJECT lo_employee.
```

### NEW vs CREATE OBJECT

| NEW | CREATE OBJECT |
|---|---|
| Modern constructor expression | Classic statement |
| Supports inline declaration | Usually separate declaration |
| Preferred in modern ABAP | Still seen in legacy code |

## Local vs Global

| Local class | Global class |
|---|---|
| Defined inside program | Repository object |
| Usually program-specific | Reusable across programs |
| Good for local logic | Good for reusable services |

## Object reference

```abap
DATA lo_employee TYPE REF TO lcl_employee.
```

A reference variable points to an object.

```abap
IF lo_employee IS BOUND.
  lo_employee->display( ).
ENDIF.
```

`IS BOUND` checks whether the reference points to an object.
