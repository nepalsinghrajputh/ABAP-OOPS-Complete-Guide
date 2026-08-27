# 05 - Attributes

## Instance attribute

```abap
DATA mv_name TYPE string.
```

Each object has its own value.

## Static attribute

```abap
CLASS-DATA gv_count TYPE i.
```

One class-level value is shared by instances in the internal session.

| Instance | Static |
|---|---|
| DATA | CLASS-DATA |
| Object-specific | Class-specific |
| One state per object | Shared class state |
| `lo_obj->` | `zcl_class=>` |

Example counter:

```abap
CLASS zcl_counter DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS increment.
    CLASS-METHODS get_count RETURNING VALUE(rv_count) TYPE i.
  PRIVATE SECTION.
    CLASS-DATA gv_count TYPE i.
ENDCLASS.

CLASS zcl_counter IMPLEMENTATION.
  METHOD increment.
    gv_count += 1.
  ENDMETHOD.

  METHOD get_count.
    rv_count = gv_count.
  ENDMETHOD.
ENDCLASS.
```
