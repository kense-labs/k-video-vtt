---- MODULE Contract ----
\* sync: 39d88a30db4e675b5b2c8be9525eade57bfe5e69
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@39d88a3
\* anchor accepted: verification/model.k:5@39d88a3
\* anchor post: verification/model.k:5@39d88a3
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5}
Observed == {4,5}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@39d88a3
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
