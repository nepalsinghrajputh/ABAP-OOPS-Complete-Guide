# 12 - Abstract and Final

## Abstract class

```abap
CLASS zcl_document DEFINITION ABSTRACT.
  PUBLIC SECTION.
    METHODS process ABSTRACT.
ENDCLASS.
```

An abstract class cannot be instantiated directly.

## Abstract method

```abap
METHODS process ABSTRACT.
```

A concrete subclass must implement the required abstract behavior.

## Final class

```abap
CLASS zcl_utility DEFINITION FINAL.
ENDCLASS.
```

A final class cannot be inherited.

## Final method

```abap
METHODS validate FINAL.
```

It cannot be redefined.

| Abstract | Final |
|---|---|
| Designed for extension | Prevents extension |
| Abstract class cannot instantiate | Final class can instantiate |
| Abstract methods require implementation | Final methods prevent redefinition |
