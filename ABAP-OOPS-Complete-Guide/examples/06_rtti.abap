REPORT z_oop_rtti.

TYPES:
  BEGIN OF ty_employee,
    id     TYPE string,
    name   TYPE string,
    salary TYPE decfloat34,
  END OF ty_employee.

START-OF-SELECTION.
  DATA(ls_employee) = VALUE ty_employee(
    id = '1001'
    name = 'NEPAL'
    salary = '100000' ).

  DATA(lo_type) = cl_abap_typedescr=>describe_by_data( ls_employee ).
  WRITE / lo_type->absolute_name.

  DATA(lo_struct) = CAST cl_abap_structdescr( lo_type ).
  DATA(lt_components) = lo_struct->get_components( ).

  LOOP AT lt_components INTO DATA(ls_component).
    WRITE / ls_component-name.
  ENDLOOP.
