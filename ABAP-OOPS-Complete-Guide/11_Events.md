# 11 - Events

## What is an OOP event?

An event is a notification mechanism. A publisher announces that something happened; registered handler methods react.

## Event flow

```text
Publisher
   |
RAISE EVENT
   |
Event
   |
+--------+--------+
|                 |
Handler 1       Handler 2
```

## 1. Declare event

```abap
CLASS zcl_order DEFINITION.
  PUBLIC SECTION.
    EVENTS order_created
      EXPORTING VALUE(ev_order_id) TYPE string.

    METHODS create_order.
ENDCLASS.
```

## 2. Raise event

```abap
METHOD create_order.
  DATA(lv_id) = `ORD1001`.

  RAISE EVENT order_created
    EXPORTING
      ev_order_id = lv_id.
ENDMETHOD.
```

## 3. Declare handler

```abap
CLASS zcl_handler DEFINITION.
  PUBLIC SECTION.
    METHODS on_order_created
      FOR EVENT order_created OF zcl_order.
ENDCLASS.
```

## 4. Implement handler

```abap
METHOD on_order_created.
  WRITE / |Order created: { ev_order_id }|.
ENDMETHOD.
```

## 5. Register handler

```abap
DATA(lo_order) = NEW zcl_order( ).
DATA(lo_handler) = NEW zcl_handler( ).

SET HANDLER lo_handler->on_order_created
            FOR lo_order.
```

## 6. Trigger

```abap
lo_order->create_order( ).
```

Execution:

```text
create_order( )
      |
      v
RAISE EVENT
      |
      v
Registered handler(s)
      |
      v
Handler method executes
```

## Important terms

| Term | Meaning |
|---|---|
| Publisher | Raises event |
| Event | Notification definition |
| Subscriber/Handler | Receives notification |
| Handler method | Method executed on event |
| SET HANDLER | Registers handler |
| RAISE EVENT | Triggers event |

## Instance vs static event

Instance:
```abap
EVENTS data_changed.
```

Static:
```abap
CLASS-EVENTS configuration_changed.
```

## Event vs method

| Event | Method |
|---|---|
| Notification | Direct request |
| Publisher may not know consumers | Caller directly invokes target |
| Multiple handlers possible | Direct call |
| `RAISE EVENT` | `obj->method( )` |

## Event vs classical ABAP events

OOP events are object-oriented publisher/subscriber notifications. They are different from report-processing events such as `START-OF-SELECTION`.

## Common mistakes
- Forgetting `SET HANDLER`
- Registering the handler for the wrong source object
- Raising the event before handler registration
- Confusing OOP events with report events
