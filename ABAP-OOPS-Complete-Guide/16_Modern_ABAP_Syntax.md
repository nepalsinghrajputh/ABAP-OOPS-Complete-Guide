# 16 - Modern ABAP Syntax with OOP

## Inline declarations

```abap
DATA(lv_name) = 'NEPAL'.
```

## NEW

```abap
DATA(lo_obj) = NEW zcl_employee( ).
```

## VALUE

```abap
DATA(ls_emp) = VALUE ty_employee(
  id   = '1001'
  name = 'NEPAL' ).
```

## COND

```abap
DATA(lv_text) = COND string(
  WHEN lv_status = 'S' THEN 'Success'
  WHEN lv_status = 'E' THEN 'Error'
  ELSE 'Unknown' ).
```

## SWITCH

```abap
DATA(lv_text) = SWITCH string(
  lv_status
  WHEN 'S' THEN 'Success'
  WHEN 'E' THEN 'Error'
  ELSE 'Unknown' ).
```

## CORRESPONDING

```abap
DATA(ls_target) = CORRESPONDING #( ls_source ).
```

## REDUCE

```abap
DATA(lv_total) = REDUCE decfloat34(
  INIT total = CONV decfloat34( 0 )
  FOR ls_item IN lt_items
  NEXT total = total + ls_item-amount ).
```

## Method chaining

```abap
DATA(lv_name) = lo_service->get_customer( )->get_name( ).
```

Use chaining only when it remains readable and error handling is clear.
