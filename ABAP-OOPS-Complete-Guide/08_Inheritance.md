# 08 - Inheritance and Redefinition

Inheritance models an `is-a` relationship.

```abap
CLASS zcl_employee DEFINITION.
  PUBLIC SECTION.
    METHODS work.
ENDCLASS.

CLASS zcl_manager DEFINITION
  INHERITING FROM zcl_employee.
  PUBLIC SECTION.
    METHODS work REDEFINITION.
ENDCLASS.
```

Implementation:
```abap
METHOD work.
  super->work( ).
  WRITE / 'Additional manager behavior'.
ENDMETHOD.
```

`SUPER->` accesses the superclass implementation.

## Inheritance advantages
- Reuse
- Specialization
- Polymorphism

## Caution
Do not use inheritance simply to reuse code. Use it when the subclass genuinely represents a specialization of the superclass.
