# 14 - Friends, References and Casting

## Friend classes

Friendship can grant a class controlled access to otherwise restricted components.

Use it carefully because it weakens encapsulation.

## ME

```abap
me->mv_name
```

Refers to the current object.

## SUPER

```abap
super->process( ).
```

Refers to superclass implementation.

## References

```abap
DATA lo_employee TYPE REF TO zcl_employee.
```

## IS BOUND

```abap
IF lo_employee IS BOUND.
ENDIF.
```

## IS INSTANCE OF

```abap
IF lo_employee IS INSTANCE OF zcl_manager.
ENDIF.
```

## CAST

```abap
DATA(lo_manager) = CAST zcl_manager( lo_employee ).
```

Casting changes the static view of a compatible object reference; runtime compatibility is required for downcasts.
