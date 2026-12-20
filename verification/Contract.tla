---- MODULE Contract ----
\* sync: c5cc43ba0a93bd84a2bbbd63a1ad32594e6fc9b6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c5cc43b
\* anchor accepted: verification/model.k:5@c5cc43b
\* anchor post: verification/model.k:5@c5cc43b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,5,6,8,9,14,15,17,18,20,21}
Observed == {2,3,5,6,8,9,14,15,17,18,20,21}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c5cc43b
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
