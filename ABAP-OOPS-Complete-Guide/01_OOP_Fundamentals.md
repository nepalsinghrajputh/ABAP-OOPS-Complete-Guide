# 01 - OOP Fundamentals

## What is OOP?
Object-Oriented Programming organizes software around objects containing state and behavior.

In ABAP Objects:
- Class = blueprint
- Object = runtime instance
- Attribute = state
- Method = behavior
- Constructor = initialization
- Interface = contract
- Event = notification
- Inheritance = specialization
- Polymorphism = common contract/reference with different implementations

## Four pillars

### Encapsulation
Protect internal data and expose controlled operations.

### Abstraction
Expose essential behavior while hiding implementation details.

### Inheritance
Derive a specialized class from a superclass.

### Polymorphism
The same reference/contract can work with different implementations.

## Procedural vs OOP

Procedural code tends to organize processing around procedures.

OOP organizes responsibilities around objects/classes.

```abap
CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    METHODS display.
ENDCLASS.

CLASS lcl_employee IMPLEMENTATION.
  METHOD display.
    WRITE / 'Employee'.
  ENDMETHOD.
ENDCLASS.
```

```abap
DATA(lo_employee) = NEW lcl_employee( ).
lo_employee->display( ).
```

## When OOP is useful
- Reusable business logic
- Complex applications
- Maintainable services
- Testable code
- Loose coupling
- Extensible designs
