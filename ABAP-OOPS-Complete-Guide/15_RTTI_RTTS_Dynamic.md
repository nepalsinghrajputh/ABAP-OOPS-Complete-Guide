# 15 - RTTI, RTTS and Dynamic Programming

## RTTI
Runtime Type Identification is about inspecting type information at runtime.

## RTTS
Runtime Type Services provide classes and APIs for runtime type descriptions and dynamic type work.

Important classes:
- `CL_ABAP_TYPEDESCR`
- `CL_ABAP_STRUCTDESCR`
- `CL_ABAP_TABLEDESCR`
- `CL_ABAP_ELEMDESCR`

Example:

```abap
DATA(lo_type) = cl_abap_typedescr=>describe_by_data( ls_data ).

WRITE / lo_type->absolute_name.
```

For a structure:

```abap
DATA(lo_struct) = CAST cl_abap_structdescr( lo_type ).
DATA(lt_components) = lo_struct->get_components( ).

LOOP AT lt_components INTO DATA(ls_component).
  WRITE / ls_component-name.
ENDLOOP.
```

## Dynamic programming

Use dynamic techniques when the type or structure genuinely must be determined at runtime, such as generic frameworks.

Prefer static typing when possible because it gives better readability and compiler checks.
