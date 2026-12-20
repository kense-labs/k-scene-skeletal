---- MODULE Contract ----
\* sync: 84761706ec6f74e27ada4587a564ad97bf9c1daa
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8476170
\* anchor accepted: verification/model.k:5@8476170
\* anchor post: verification/model.k:5@8476170
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7}
Observed == {6,7}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8476170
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
