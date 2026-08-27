# 19 - OOP Design Patterns in ABAP

## Factory
Creates the appropriate implementation without forcing callers to know construction details.

```text
Factory
  |
  +--> Card Payment
  +--> Bank Payment
```

## Strategy
Allows an algorithm/behavior to be selected at runtime.

## Singleton
Restricts a class to a controlled single instance per intended scope. Use carefully; global state can hurt testability.

## Repository
Encapsulates persistence/data access behind a clean interface.

## Dependency Injection
A class receives its collaborators instead of constructing all dependencies internally.

Example:

```text
OrderService
     |
     +-- ZIF_REPOSITORY
             |
       +-----+-----+
       |           |
    Real Repo   Mock Repo
```

## Observer
One publisher notifies interested subscribers. ABAP OOP events are a natural mechanism for observer-like notification.

## Pattern selection
Do not use patterns just because they exist. Use the simplest design that solves the actual coupling/creation/behavior problem.
