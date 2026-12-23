# TLC verification for DeletionRetry

**Failed or incomplete** · TLC exit code 12

Run started 2026-12-21T05:07:03.168036+00:00. This result applies to the model and configuration below.

## Invocation

    java -cp tla2tools.jar tlc2.TLC -workers 1 -config DeletionRetry.cfg DeletionRetry.tla

## Inputs (SHA-256)

- DeletionRetry.cfg  f6c556b8fb93df2b07db5c5903d78995506ebd34ff2f59a4165d319d80a58248
- DeletionRetry.tla  a7e1701a7c475357bc14281e3ed2170abf0d36b207bc1cdc45d1cfbb9d74f7ec
- TLC jar  b6cd3c359d6b9f5ee8af6699fb8e0e87606cbbff644954fbe79fd8f4b68da6f7

## Configuration

    SPECIFICATION Spec
    CONSTANTS
        Deduplicate = FALSE
        TrustTimeout = FALSE
    INVARIANT OneJob ConfirmedErase



## TLC output

    TLC2 Version 2026.12.16.022133 (rev: 7c00e6c)

    Warning: Please run the Java VM, which executes TLC with a throughput optimized garbage collector, by passing the "-XX:+UseParallelGC" property.
    (Use the -nowarning option to disable this warning.)

    Running breadth-first search Model-Checking with fp 58 and seed -1043107726091911080 with 1 worker on 20 cores with 8136MB heap and 64MB offheap memory [pid: 13476] (Windows 11 10.0 amd64, Oracle Corporation 22.0.1 64bit, MSBDiskFPSet, DiskStateQueue).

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

    Starting... (2026-12-21 07:07:03)

    Computing initial states...

    Finished computing initial states: 1 distinct state generated at 2026-12-21 07:07:03.

    Error: Invariant OneJob is violated.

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
    /\ outcome = "unknown"
    /\ sent = 1
    /\ erased = FALSE


    State 3: <Retry line 15, col 10 to line 17, col 44 of module DeletionRetry>
    /\ jobs = 0
    /\ auth = TRUE
    /\ waiting = 2
    /\ outcome = "awaiting"
    /\ sent = 2
    /\ erased = FALSE


    State 4: <Commit line 23, col 11 to line 26, col 45 of module DeletionRetry>
    /\ jobs = 1
    /\ auth = TRUE
    /\ waiting = 1
    /\ outcome = "awaiting"
    /\ sent = 2
    /\ erased = FALSE


    State 5: <Commit line 23, col 11 to line 26, col 45 of module DeletionRetry>
    /\ jobs = 2
    /\ auth = TRUE
    /\ waiting = 0
    /\ outcome = "awaiting"
    /\ sent = 2
    /\ erased = FALSE


    48 states generated, 32 distinct states found, 14 states left on queue.

    The depth of the complete state graph search is 5.

    Finished in 00s at (2026-12-21 07:07:03)

    Trace exploration spec path: .\DeletionRetry_TTrace_1797829623.tla
