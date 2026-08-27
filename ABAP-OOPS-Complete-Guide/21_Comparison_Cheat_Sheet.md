# 21 - OOP ABAP Comparison Cheat Sheet

## Class vs Object
Class = blueprint. Object = runtime instance.

## Local vs Global class
Local = program-specific. Global = repository-wide reusable class.

## Instance vs Static
Instance state belongs to objects. Static state belongs to the class.

## Instance method vs Static method
Instance method uses object state. Static method is called through the class and does not require an object instance.

## CONSTRUCTOR vs CLASS_CONSTRUCTOR
Instance initialization vs class-level initialization.

## Public vs Protected vs Private
External access vs class/subclass access vs declaring-class-only access.

## Inheritance vs Interface
Inheritance models specialization and can reuse implementation. Interface models a contract and supports multiple capabilities.

## Interface vs Abstract class
Interface is primarily a contract. Abstract class is a non-instantiable base class that can provide shared state/implementation.

## Abstract vs Final
Abstract encourages specialization; final prevents specialization.

## Event vs Method
Event is notification to registered handlers; method is a direct invocation.

## Event vs Interface
Event communicates that something happened. Interface defines behavior a class must provide.

## Upcasting vs Downcasting
Specific -> general vs general -> specific.

## Composition vs Inheritance
Has-a/uses-a vs is-a.

## Exception vs MESSAGE
Exception is an OOP error object that can be propagated/caught; MESSAGE is a traditional ABAP messaging mechanism.
