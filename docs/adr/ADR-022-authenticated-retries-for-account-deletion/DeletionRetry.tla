------------------------- MODULE DeletionRetry -------------------------
EXTENDS Naturals
CONSTANTS Deduplicate, TrustTimeout
VARIABLES sent, waiting, jobs, auth, outcome, erased
vars == <<sent, waiting, jobs, auth, outcome, erased>>

\* One confirmed UID, one initial POST and at most one user retry.
Init == /\ sent = 1 /\ waiting = 1 /\ jobs = 0 /\ auth = TRUE
        /\ outcome = "awaiting" /\ erased = FALSE

Timeout == /\ outcome = "awaiting"
           /\ outcome' = IF TrustTimeout THEN "accepted" ELSE "unknown"
           /\ UNCHANGED <<sent, waiting, jobs, auth, erased>>

Retry == /\ outcome = "unknown" /\ auth /\ sent = 1
         /\ sent' = 2 /\ waiting' = waiting + 1 /\ outcome' = "awaiting"
         /\ UNCHANGED <<jobs, auth, erased>>

\* Losing a request before commit and losing the response are distinct.
Drop == /\ waiting > 0 /\ waiting' = waiting - 1
        /\ UNCHANGED <<sent, jobs, auth, outcome, erased>>

Commit == /\ waiting > 0 /\ auth /\ waiting' = waiting - 1
          /\ jobs' = IF Deduplicate THEN 1 ELSE jobs + 1
          /\ outcome' \in {outcome, "accepted"}
          /\ UNCHANGED <<sent, auth, erased>>

LoseAuth == /\ auth /\ auth' = FALSE
            /\ UNCHANGED <<sent, waiting, jobs, outcome, erased>>

Escalate == /\ outcome = "unknown" /\ (~auth \/ sent = 2)
            /\ outcome' = "support"
            /\ UNCHANGED <<sent, waiting, jobs, auth, erased>>

Erase == /\ outcome = "accepted" /\ ~erased /\ erased' = TRUE
         /\ UNCHANGED <<sent, waiting, jobs, auth, outcome>>

Stop == /\ (erased \/ outcome = "support") /\ UNCHANGED vars
Next == Timeout \/ Retry \/ Drop \/ Commit \/ LoseAuth \/ Escalate \/ Erase \/ Stop
Spec == Init /\ [][Next]_vars
OneJob == jobs <= 1
ConfirmedErase == erased => jobs > 0
\* Diagnostic only. Can sign-in loss hide an accepted job?
AlwaysRecover == ~(outcome = "support" /\ jobs > 0 /\ ~auth)
=======================================================================
