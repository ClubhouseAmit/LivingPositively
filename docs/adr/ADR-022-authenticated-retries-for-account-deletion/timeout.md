# TLC verification for DeletionRetry

**Failed or incomplete** · TLC exit code 12

Run started 2026-12-21T05:07:04.373247+00:00. This result applies to the model and configuration below.

## Invocation

    java -cp tla2tools.jar tlc2.TLC -workers 1 -config DeletionRetry.cfg DeletionRetry.tla

## Inputs (SHA-256)

- DeletionRetry.cfg  ae3a1b52a3c496b4c752741422858ec680fc9ed0823a7cee632d176729a2a6e6
- DeletionRetry.tla  a7e1701a7c475357bc14281e3ed2170abf0d36b207bc1cdc45d1cfbb9d74f7ec
- TLC jar  b6cd3c359d6b9f5ee8af6699fb8e0e87606cbbff644954fbe79fd8f4b68da6f7

## Configuration

    SPECIFICATION Spec
    CONSTANTS
        Deduplicate = TRUE
        TrustTimeout = TRUE
    INVARIANT OneJob ConfirmedErase



## TLC output

    TLC2 Version 2026.12.16.022133 (rev: 7c00e6c)

    Warning: Please run the Java VM, which executes TLC with a throughput optimized garbage collector, by passing the "-XX:+UseParallelGC" property.
    (Use the -nowarning option to disable this warning.)

    Running breadth-first search Model-Checking with fp 70 and seed -6214538172664637893 with 1 worker on 20 cores with 8136MB heap and 64MB offheap memory [pid: 50684] (Windows 11 10.0 amd64, Oracle Corporation 22.0.1 64bit, MSBDiskFPSet, DiskStateQueue).

    [local module paths omitted]

    Semantic processing of module Naturals

    Semantic processing of module Sequences

    Semantic processing of module FiniteSets

    Semantic processing of module TLC

    Semantic processing of module Integers

    Semantic processing of module TLCExt

    Semantic processing of module _TLCTrace

    Semantic processing of module DeletionRetry

    Linting of module TLCExt

    Linting of module _TLCTrace

    Linting of module DeletionRetry

    Starting... (2026-12-21 07:07:04)

    Computing initial states...

    Finished computing initial states: 1 distinct state generated at 2026-12-21 07:07:04.

    Error: Invariant ConfirmedErase is violated.

    Error: The behavior up to this point is:

    State 1: <Initial predicate>
    /\ jobs = 0
    /\ auth = TRUE
    /\ waiting = 1
    /\ outcome = "awaiting"
    /\ sent = 1
    /\ erased = FALSE


    State 2: <Timeout line 11, col 12 to line 13, col 61 of module DeletionRetry>
    /\ jobs = 0
    /\ auth = TRUE
    /\ waiting = 1
    /\ outcome = "accepted"
    /\ sent = 1
    /\ erased = FALSE


    State 3: <Erase line 35, col 10 to line 36, col 60 of module DeletionRetry>
    /\ jobs = 0
    /\ auth = TRUE
    /\ waiting = 1
    /\ outcome = "accepted"
    /\ sent = 1
    /\ erased = TRUE


    10 states generated, 9 distinct states found, 6 states left on queue.

    The depth of the complete state graph search is 3.

    Finished in 00s at (2026-12-21 07:07:04)

    Trace exploration spec path: .\DeletionRetry_TTrace_1797829624.tla
