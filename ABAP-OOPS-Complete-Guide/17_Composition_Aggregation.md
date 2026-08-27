# 17 - Composition and Aggregation

## Composition

An object owns/contains another object's responsibility strongly.

Example:
```text
Order
  |
  +-- OrderItems
```

## Aggregation

Objects are associated, but lifecycle/ownership is less strong.

## Composition vs inheritance

| Composition | Inheritance |
|---|---|
| Has-a / uses-a | Is-a |
| Flexible | Strong hierarchy |
| Easy to replace dependency | Strong coupling |
| Often preferred for services | Best for genuine specialization |

Example service design:

```text
OrderService
   |
   +--> Validator
   +--> Repository
   +--> Logger
```

The service composes/uses collaborators instead of inheriting from them.
