---- MODULE Contract ----
\* sync: 72f3cd9b00c2166f649bc66a5bde073f35691f25
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@72f3cd9
\* anchor accepted: verification/model.k:5@72f3cd9
\* anchor post: verification/model.k:5@72f3cd9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5}
Observed == {4,5}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@72f3cd9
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
