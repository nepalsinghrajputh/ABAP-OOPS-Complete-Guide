# 13 - Class-Based Exceptions

Class-based exceptions represent errors as objects.

```abap
TRY.
    lo_service->process( ).
  CATCH zcx_business_error INTO DATA(lx_error).
    DATA(lv_text) = lx_error->get_text( ).
ENDTRY.
```

Raise:
```abap
RAISE EXCEPTION TYPE zcx_business_error.
```

Custom exception classes give errors business meaning.

## TRY / CATCH / CLEANUP

```abap
TRY.
    lo_service->process( ).
  CATCH zcx_validation INTO DATA(lx_error).
    "handle error
  CLEANUP.
    "cleanup if necessary
ENDTRY.
```

Prefer catching meaningful exception types at the right boundary rather than catching `CX_ROOT` everywhere.

| Exception object | MESSAGE |
|---|---|
| OOP error object | Traditional message mechanism |
| Structured propagation | Often immediate/user-oriented |
| Catchable | Context dependent |
