# 20 - Testing OOP ABAP

OOP helps testing because responsibilities can be isolated.

## Dependency injection

Instead of:

```abap
DATA(lo_repo) = NEW zcl_real_repository( ).
```

inside every service, depend on an abstraction and inject the implementation.

```text
Service
  |
  v
Interface
  |
  +--> Production implementation
  +--> Test double
```

## Benefits
- Replace dependencies
- Isolate business logic
- Create deterministic tests
- Reduce database/external-system dependency

## Test-friendly class
- Small responsibilities
- Clear public contract
- Low coupling
- Few hidden global dependencies
