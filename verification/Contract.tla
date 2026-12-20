---- MODULE Contract ----
\* sync: 8eb51cd83825e7dcd961df02e201ab6bd49e3f72
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8eb51cd
\* anchor accepted: verification/model.k:5@8eb51cd
\* anchor post: verification/model.k:5@8eb51cd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11,12,13,14,16,17,18,19,20,21}
Observed == {9,10,11,12,13,14,16,17,18,19,20,21}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8eb51cd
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
