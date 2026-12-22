---- MODULE Contract ----
\* sync: 49054e6329b189a7d415a1606cfc44299afeae67
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@49054e6
\* anchor accepted: verification/model.k:5@49054e6
\* anchor post: verification/model.k:5@49054e6
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,10,11,12,15,17}
Observed == {6,7,8,10,11,12,15,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@49054e6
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
