-------------------------- MODULE DeletionLease --------------------------
EXTENDS Naturals
VARIABLES job, active, http, failure, reply
vars == <<job, active, http, failure, reply>>
Init == /\ job = "due" /\ active = {} /\ http = "ready"
        /\ failure = TRUE /\ reply = "none"
Claim(w) == /\ job = "due"
            /\ w = "scheduler" \/ (w = "api" /\ http = "closed")
            /\ job' = "leased" /\ active' = active \cup {w}
            /\ UNCHANGED <<http, failure, reply>>
Finish == /\ active # {} /\ active' = {} /\ job' = "complete"
          /\ UNCHANGED <<http, failure, reply>>
Crash == /\ failure /\ active # {}
         /\ active' = {} /\ failure' = FALSE
         /\ UNCHANGED <<job, http, reply>>
Expire == /\ job = "leased" /\ active = {}
          /\ job' = "due" /\ UNCHANGED <<active, http, failure, reply>>
Respond == /\ http = "ready"
           /\ reply' = IF job = "complete" THEN "complete" ELSE "pending"
           /\ http' = "closed" /\ UNCHANGED <<job, active, failure>>
Recover == Claim("scheduler") \/ Finish \/ Expire
Next == Recover \/ Claim("api") \/ Crash \/ Respond
        \/ (job = "complete" /\ UNCHANGED vars)
Spec == Init /\ [][Next]_vars /\ WF_vars(Recover)
Exclusive == active # {"api", "scheduler"}
Verified == reply = "complete" => job = "complete"
EventuallyDone == <>(job = "complete")
=============================================================================
