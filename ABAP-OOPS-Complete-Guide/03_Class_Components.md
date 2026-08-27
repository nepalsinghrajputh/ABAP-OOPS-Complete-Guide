# 03 - Class Components

A class can contain:
- Attributes
- Methods
- Events
- Types
- Constants

Example:

```abap
CLASS zcl_employee DEFINITION.
  PUBLIC SECTION.
    CONSTANTS c_active TYPE abap_bool VALUE abap_true.
    TYPES ty_status TYPE c LENGTH 1.

    METHODS display.

    EVENTS employee_changed.

  PRIVATE SECTION.
    DATA mv_name TYPE string.
ENDCLASS.
```

## Instance vs class components

Instance components belong to each object.

Class components are shared at class level.

```abap
DATA mv_name TYPE string.
CLASS-DATA gv_count TYPE i.
```

Instance access uses `->`.

Static/class access uses `=>`.
