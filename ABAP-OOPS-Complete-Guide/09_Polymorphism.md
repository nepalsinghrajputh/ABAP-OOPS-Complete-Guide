# 09 - Polymorphism

Polymorphism allows a general reference to work with different concrete implementations.

```abap
DATA lo_employee TYPE REF TO zcl_employee.

lo_employee = NEW zcl_manager( ).
lo_employee->work( ).
```

If `WORK` is redefined, runtime dispatch selects the manager implementation.

## Upcasting
Specific object -> general reference.

```abap
DATA(lo_employee) = NEW zcl_manager( ).
DATA(lo_base) TYPE REF TO zcl_employee.
lo_base = lo_employee.
```

## Downcasting
General reference -> specific type.

```abap
DATA(lo_manager) = CAST zcl_manager( lo_base ).
```

It is only valid if the runtime object is compatible.

| Upcasting | Downcasting |
|---|---|
| Specific -> general | General -> specific |
| Usually safe | Can fail |
| Enables polymorphism | Retrieves specialization |
