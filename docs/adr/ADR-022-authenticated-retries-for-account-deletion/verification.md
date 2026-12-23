# TLC verification for DeletionRetry

**Passed** · TLC exit code 0

Run started 2026-12-21T05:06:51.174030+00:00. This result applies to the model and configuration below.

## Invocation

    java -cp tla2tools.jar tlc2.TLC -workers 1 -config DeletionRetry.cfg DeletionRetry.tla

## Inputs (SHA-256)

- DeletionRetry.cfg  16f49965ca35798c41795c247548f1207c643fae05d297d5426e08dc52de6488
- DeletionRetry.tla  a7e1701a7c475357bc14281e3ed2170abf0d36b207bc1cdc45d1cfbb9d74f7ec
- TLC jar  b6cd3c359d6b9f5ee8af6699fb8e0e87606cbbff644954fbe79fd8f4b68da6f7

## Configuration

    SPECIFICATION Spec
    CONSTANTS
        Deduplicate = TRUE
        TrustTimeout = FALSE
    INVARIANT OneJob ConfirmedErase


## TLC output

    TLC2 Version 2026.12.16.022133 (rev: 7c00e6c)

    Warning: Please run the Java VM, which executes TLC with a throughput optimized garbage collector, by passing the "-XX:+UseParallelGC" property.
    (Use the -nowarning option to disable this warning.)

    Running breadth-first search Model-Checking with fp 12 and seed 251114571671325438 with 1 worker on 20 cores with 8136MB heap and 64MB offheap memory [pid: 13704] (Windows 11 10.0 amd64, Oracle Corporation 22.0.1 64bit, MSBDiskFPSet, DiskStateQueue).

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

    Starting... (2026-12-21 07:06:51)

    Computing initial states...

    Finished computing initial states: 1 distinct state generated at 2026-12-21 07:06:51.

    Model checking completed. No error has been found.
      Estimates of the probability that TLC did not check all reachable states
      because two distinct states had the same fingerprint:
      calculated (optimistic):  val = 2.6E-16

    141 states generated, 57 distinct states found, 0 states left on queue.

    The depth of the complete state graph search is 8.

    The average outdegree of the complete state graph is 1 (minimum is 0, the maximum 5 and the 95th percentile is 4).

    Finished in 00s at (2026-12-21 07:06:51)
