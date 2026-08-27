# 18 - Cohesion and Coupling

## High cohesion

A class should contain closely related responsibilities.

Good:
```text
ZCL_MATERIAL_VALIDATOR
  -> validate_material
  -> validate_material_type
  -> validate_plant
```

Bad:
```text
ZCL_EVERYTHING
  -> DB
  -> Email
  -> ALV
  -> File
  -> API
  -> Validation
```

## Low coupling

Avoid unnecessary dependency between classes.

Prefer:
```text
Business service -> Interface -> Concrete implementation
```

over hard-coding every concrete dependency.

## Single Responsibility

A class should have one primary reason to change.

These principles improve maintainability and testability.
