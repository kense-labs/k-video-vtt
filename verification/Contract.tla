---- MODULE Contract ----
\* sync: f2397ff8b732832731c74f4059e245b9206c3ed4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f2397ff
\* anchor accepted: verification/model.k:5@f2397ff
\* anchor post: verification/model.k:5@f2397ff
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5}
Observed == {4,5}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f2397ff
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
