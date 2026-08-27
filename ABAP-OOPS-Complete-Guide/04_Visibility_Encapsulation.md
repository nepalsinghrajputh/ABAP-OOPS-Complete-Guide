# 04 - Visibility and Encapsulation

## Visibility

| Section | Declaring class | Subclass | External consumer |
|---|---:|---:|---:|
| PUBLIC | Yes | Yes | Yes |
| PROTECTED | Yes | Yes | No |
| PRIVATE | Yes | No | No |

## Encapsulation

Do not expose internal state unnecessarily.

Less controlled:
```abap
PUBLIC SECTION.
  DATA mv_salary TYPE decfloat34.
```

Better:
```abap
PUBLIC SECTION.
  METHODS set_salary IMPORTING iv_salary TYPE decfloat34.
  METHODS get_salary RETURNING VALUE(rv_salary) TYPE decfloat34.

PRIVATE SECTION.
  DATA mv_salary TYPE decfloat34.
```

```abap
METHOD set_salary.
  IF iv_salary < 0.
    RAISE EXCEPTION TYPE zcx_invalid_salary.
  ENDIF.
  mv_salary = iv_salary.
ENDMETHOD.
```

Encapsulation means consumers use a stable public contract while implementation details remain protected.
