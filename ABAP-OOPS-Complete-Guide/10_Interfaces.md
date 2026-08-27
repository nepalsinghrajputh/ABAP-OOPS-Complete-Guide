# 10 - Interfaces

## What is an interface?

An interface is a contract. It specifies capabilities that implementing classes provide.

```abap
INTERFACE zif_payment.
  METHODS pay
    IMPORTING
      iv_amount TYPE decfloat34.
ENDINTERFACE.
```

Implementation:

```abap
CLASS zcl_card_payment DEFINITION.
  PUBLIC SECTION.
    INTERFACES zif_payment.
ENDCLASS.

CLASS zcl_card_payment IMPLEMENTATION.
  METHOD zif_payment~pay.
    WRITE / |Card payment: { iv_amount }|.
  ENDMETHOD.
ENDCLASS.
```

## Interface reference

```abap
DATA lo_payment TYPE REF TO zif_payment.
lo_payment = NEW zcl_card_payment( ).
lo_payment->pay( iv_amount = 1000 ).
```

The consumer depends on the contract, not necessarily on the concrete class.

## Multiple interfaces

```abap
CLASS zcl_service DEFINITION.
  PUBLIC SECTION.
    INTERFACES zif_payment.
    INTERFACES zif_logger.
ENDCLASS.
```

## Interface vs inheritance

| Interface | Inheritance |
|---|---|
| Contract/capability | Parent-child specialization |
| Multiple interfaces can be implemented | One direct superclass |
| Strong for loose coupling | Stronger structural relationship |
| No shared instance implementation by itself | Can reuse inherited implementation |

## Interface vs abstract class

| Interface | Abstract class |
|---|---|
| Contract | Base class |
| Multiple interfaces possible | One superclass |
| Great for replaceable implementations | Useful for shared state/implementation |
| No instance of interface itself | Abstract class cannot be instantiated |

## Interface polymorphism

```text
              ZIF_PAYMENT
                   |
          +--------+--------+
          |                 |
      CardPayment       BankPayment
          |                 |
          +--------+--------+
                   |
          REF TO ZIF_PAYMENT
                   |
                 PAY( )
```

This is one of the most important OOP ABAP concepts.
