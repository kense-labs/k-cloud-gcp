---- MODULE Contract ----
\* sync: e52f1d79acea37edff55a12ee8621d33577d0c07
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e52f1d7
\* anchor accepted: verification/model.k:5@e52f1d7
\* anchor post: verification/model.k:5@e52f1d7
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {13,14,15}
Observed == {13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e52f1d7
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
