# 06 - Methods and Parameters

## Instance method

```abap
METHODS calculate.
```

Call:
```abap
lo_obj->calculate( ).
```

## Static method

```abap
CLASS-METHODS get_config.
```

Call:
```abap
zcl_config=>get_config( ).
```

## Parameter types

| Parameter | Purpose |
|---|---|
| IMPORTING | Input |
| EXPORTING | Output |
| CHANGING | Input and output |
| RETURNING | Functional result |

Example:

```abap
METHODS add
  IMPORTING
    iv_a TYPE i
    iv_b TYPE i
  RETURNING VALUE(rv_result) TYPE i.
```

```abap
DATA(lv_sum) = lo_calc->add(
  iv_a = 10
  iv_b = 20 ).
```

## RETURNING vs EXPORTING

| RETURNING | EXPORTING |
|---|---|
| Normally one logical result | Can return multiple outputs |
| Convenient in expressions | Useful for multiple output parameters |
| Supports functional style | Traditional explicit output |

Prefer clear parameter contracts rather than using CHANGING for convenience.
