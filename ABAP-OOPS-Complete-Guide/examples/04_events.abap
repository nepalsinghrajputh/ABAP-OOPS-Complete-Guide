REPORT z_oop_events.

CLASS lcl_order DEFINITION.
  PUBLIC SECTION.
    EVENTS order_created
      EXPORTING VALUE(ev_order_id) TYPE string.
    METHODS create.
ENDCLASS.

CLASS lcl_order IMPLEMENTATION.
  METHOD create.
    DATA(lv_order_id) = `ORD1001`.
    WRITE / |Creating { lv_order_id }|.

    RAISE EVENT order_created
      EXPORTING
        ev_order_id = lv_order_id.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_handler DEFINITION.
  PUBLIC SECTION.
    METHODS on_order_created
      FOR EVENT order_created OF lcl_order.
ENDCLASS.

CLASS lcl_handler IMPLEMENTATION.
  METHOD on_order_created.
    WRITE / |Event received: { ev_order_id }|.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  DATA(lo_order) = NEW lcl_order( ).
  DATA(lo_handler) = NEW lcl_handler( ).

  SET HANDLER lo_handler->on_order_created FOR lo_order.

  lo_order->create( ).
