
% Graph Data

d_Contract("d_MyContract") .
d_hasStatus("d_MyContract","d_Active") .
d_hasTerm("d_MyContract","d_InvalidTerm1") .
d_hasTerm("d_MyContract","d_InvalidTerm2") .
rdfs_Datatype("xsd_byte") .
rdfs_Datatype("xsd_date") .
rdfs_Datatype("xsd_decimal") .
rdfs_Datatype("xsd_double") .
rdfs_Datatype("xsd_float") .
rdfs_Datatype("xsd_int") .
rdfs_Datatype("xsd_integer") .
rdfs_Datatype("xsd_language") .
rdfs_Datatype("xsd_long") .
rdfs_Datatype("xsd_negativeInteger") .
rdfs_Datatype("xsd_nonNegativeInteger") .
rdfs_Datatype("xsd_nonPositiveInteger") .
rdfs_Datatype("xsd_positiveInteger") .
rdfs_Datatype("xsd_short") .
rdfs_Datatype("xsd_string") .
rdfs_Datatype("xsd_unsignedByte") .
rdfs_Datatype("xsd_unsignedInt") .
rdfs_Datatype("xsd_unsignedLong") .
rdfs_Datatype("xsd_unsignedShort") .
rdfs_Datatype("owl_rational") .
rdfs_Datatype("owl_real") .

% Shape Targets

targetNode("d_MyContract",d_ContractComplianceShape) .

% Constants

const("d_Active") .
const("d_MemoC") .
const("d_MemoB") .
const("d_MemoA") .
const("d_Terminated") .

% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_ContractComplianceShape_("d_MyContract","t*"):-actualTarget("d_MyContract",d_ContractComplianceShape) .

% Annotation Rules

d_hasMemo_(X,Y,"t*"):-d_hasMemo(X,Y) .
d_hasMemo_(X,Y,"t*"):-d_hasMemo_(X,Y,"t") .
bnode_80c78f8efd564dc7ae660f1dd6f4285127_st_(X,Y,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,_),d_hasMemo_(X,Y,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285126_st_(X,Y,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,_),d_hasMemo_(X,Y,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285125_st_(X,Y,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,_),d_hasMemo_(X,Y,"t*") .
d_hasStatus_(X,Y,"t*"):-d_hasStatus(X,Y) .
d_hasStatus_(X,Y,"t*"):-d_hasStatus_(X,Y,"t") .
bnode_80c78f8efd564dc7ae660f1dd6f4285124_st_(X,Y,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,_),d_hasStatus_(X,Y,"t*") .
d_hasTerm_(X,Y,"t*"):-d_hasTerm(X,Y) .
d_hasTerm_(X,Y,"t*"):-d_hasTerm_(X,Y,"t") .
bnode_80c78f8efd564dc7ae660f1dd6f4285131_st_(X,Y,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,_),d_hasTerm_(X,Y,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285130_st_(X,Y,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,_),d_hasStatus_(X,Y,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285134_st_(X,Y,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,_),d_hasStatus_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-d_ContractComplianceShape_(X,"f") .
s1_(X,"t*"):-s0_(X,"t*") .
s2_(X,"f"):-s1_(X,"t*") .
s2_(X,"t*"):-s1_(X,"f") .
s3_(X,"f"):-s2_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*"):-s3_(X,"t*") .

s4_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
d_hasMemo_(X,@new(s4,X,d_hasMemo,1..1),"t"):-choose(s4,X,d_hasMemo,1) .
choose(s4,X,d_hasMemo,1);choose(s4,X,d_hasMemo,0):-s4_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s4_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s5_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
d_hasMemo_(X,Y,"f"):-d_hasMemo_(X,Y,"t*"),d_hasMemo_(X,Y,"f") .
1 {s5_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s4_(X,"t*") .


% sh:minCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285127
s6_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s6_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s7_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s6_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s7_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s6_(X,"t*") .


% universal for bnode_80c78f8efd564dc7ae660f1dd6f4285127
s8_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
s9_(X,"f"):-s8_(X,"t*") .
s9_(X,"t*"):-s8_(X,"f") .
d_hasMemo_(X,@new(s9,X,d_hasMemo,1..1),"t"):-choose(s9,X,d_hasMemo,1) .
choose(s9,X,d_hasMemo,1);choose(s9,X,d_hasMemo,0):-s9_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s9_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s10_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s9_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s10_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s9_(X,"t*") .
s11_(X,"f"):-s10_(X,"t*") .
s11_(X,"t*"):-s10_(X,"f") .


s4_(X,"f");s6_(X,"f");s8_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*"):-s3_(X,"t*") .

s12_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
d_hasMemo_(X,@new(s12,X,d_hasMemo,1..1),"t"):-choose(s12,X,d_hasMemo,1) .
choose(s12,X,d_hasMemo,1);choose(s12,X,d_hasMemo,0):-s12_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s12_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s13_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s12_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s13_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s12_(X,"t*") .


% sh:minCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285126
s14_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s14_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s15_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s14_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s15_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s14_(X,"t*") .


% universal for bnode_80c78f8efd564dc7ae660f1dd6f4285126
s16_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
s17_(X,"f"):-s16_(X,"t*") .
s17_(X,"t*"):-s16_(X,"f") .
d_hasMemo_(X,@new(s17,X,d_hasMemo,1..1),"t"):-choose(s17,X,d_hasMemo,1) .
choose(s17,X,d_hasMemo,1);choose(s17,X,d_hasMemo,0):-s17_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s17_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s18_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s17_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s18_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s17_(X,"t*") .
s19_(X,"f"):-s18_(X,"t*") .
s19_(X,"t*"):-s18_(X,"f") .


s12_(X,"f");s14_(X,"f");s16_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*"):-s3_(X,"t*") .

s20_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
d_hasMemo_(X,@new(s20,X,d_hasMemo,1..1),"t"):-choose(s20,X,d_hasMemo,1) .
choose(s20,X,d_hasMemo,1);choose(s20,X,d_hasMemo,0):-s20_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s20_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s21_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s20_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s21_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s20_(X,"t*") .


% sh:minCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285125
s22_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s22_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s23_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s22_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s23_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s22_(X,"t*") .


% universal for bnode_80c78f8efd564dc7ae660f1dd6f4285125
s24_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
s25_(X,"f"):-s24_(X,"t*") .
s25_(X,"t*"):-s24_(X,"f") .
d_hasMemo_(X,@new(s25,X,d_hasMemo,1..1),"t"):-choose(s25,X,d_hasMemo,1) .
choose(s25,X,d_hasMemo,1);choose(s25,X,d_hasMemo,0):-s25_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s25_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s26_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s25_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s26_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s25_(X,"t*") .
s27_(X,"f"):-s26_(X,"t*") .
s27_(X,"t*"):-s26_(X,"f") .


s20_(X,"f");s22_(X,"f");s24_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*"):-s3_(X,"t*") .

s28_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
d_hasStatus_(X,@new(s28,X,d_hasStatus,1..1),"t"):-choose(s28,X,d_hasStatus,1) .
choose(s28,X,d_hasStatus,1);choose(s28,X,d_hasStatus,0):-s28_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s28_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s29_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s28_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
d_hasStatus_(X,Y,"f"):-d_hasStatus_(X,Y,"t*"),d_hasStatus_(X,Y,"f") .
1 {s29_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s28_(X,"t*") .


% sh:minCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285124
s30_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s30_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s31_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s30_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s31_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s30_(X,"t*") .


% universal for bnode_80c78f8efd564dc7ae660f1dd6f4285124
s32_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
s33_(X,"f"):-s32_(X,"t*") .
s33_(X,"t*"):-s32_(X,"f") .
d_hasStatus_(X,@new(s33,X,d_hasStatus,1..1),"t"):-choose(s33,X,d_hasStatus,1) .
choose(s33,X,d_hasStatus,1);choose(s33,X,d_hasStatus,0):-s33_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s33_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s34_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s33_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s34_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s33_(X,"t*") .
s35_(X,"f"):-s34_(X,"t*") .
s35_(X,"t*"):-s34_(X,"f") .


s28_(X,"f");s30_(X,"f");s32_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"f"):-s3_(X,"f") .
s36_(X,"f"):-s2_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*"):-s36_(X,"t*") .

% sh:maxCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285131
s37_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
s38_(X,"f"):-s37_(X,"t*") .
s38_(X,"t*"):-s37_(X,"f") .
d_hasTerm_(X,@new(s38,X,d_hasTerm,1..1),"t"):-choose(s38,X,d_hasTerm,1) .
choose(s38,X,d_hasTerm,1);choose(s38,X,d_hasTerm,0):-s38_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s38_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s39_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s38_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
d_hasTerm_(X,Y,"f"):-d_hasTerm_(X,Y,"t*"),d_hasTerm_(X,Y,"f") .
1 {s39_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s38_(X,"t*") .


% sh:minCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285131
s40_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s40_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s41_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s40_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
0 {s41_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s40_(X,"t*") .


% universal for bnode_80c78f8efd564dc7ae660f1dd6f4285131
s42_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
s43_(X,"f"):-s42_(X,"t*") .
s43_(X,"t*"):-s42_(X,"f") .
d_hasTerm_(X,@new(s43,X,d_hasTerm,1..1),"t"):-choose(s43,X,d_hasTerm,1) .
choose(s43,X,d_hasTerm,1);choose(s43,X,d_hasTerm,0):-s43_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s43_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s44_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s43_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s44_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s43_(X,"t*") .
s45_(X,"f"):-s44_(X,"t*") .
s45_(X,"t*"):-s44_(X,"f") .


s37_(X,"f");s40_(X,"f");s42_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*"):-s36_(X,"t*") .

s46_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
d_hasStatus_(X,@new(s46,X,d_hasStatus,1..1),"t"):-choose(s46,X,d_hasStatus,1) .
choose(s46,X,d_hasStatus,1);choose(s46,X,d_hasStatus,0):-s46_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s46_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s47_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s46_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s47_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s46_(X,"t*") .


% sh:minCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285130
s48_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s48_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s49_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s48_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s49_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s48_(X,"t*") .


% universal for bnode_80c78f8efd564dc7ae660f1dd6f4285130
s50_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
s51_(X,"f"):-s50_(X,"t*") .
s51_(X,"t*"):-s50_(X,"f") .
d_hasStatus_(X,@new(s51,X,d_hasStatus,1..1),"t"):-choose(s51,X,d_hasStatus,1) .
choose(s51,X,d_hasStatus,1);choose(s51,X,d_hasStatus,0):-s51_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s51_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s52_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s51_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s52_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s51_(X,"t*") .
s53_(X,"f"):-s52_(X,"t*") .
s53_(X,"t*"):-s52_(X,"f") .


s46_(X,"f");s48_(X,"f");s50_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"f"):-s36_(X,"f") .
s3_(X,"t*");s36_(X,"t*"):-s2_(X,"t*") .
s54_(X,"t*"):-s0_(X,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*"):-s54_(X,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"f"):-s54_(X,"f") .

% sh:maxCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285134
s55_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
s56_(X,"f"):-s55_(X,"t*") .
s56_(X,"t*"):-s55_(X,"f") .
d_hasStatus_(X,@new(s56,X,d_hasStatus,1..1),"t"):-choose(s56,X,d_hasStatus,1) .
choose(s56,X,d_hasStatus,1);choose(s56,X,d_hasStatus,0):-s56_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s56_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s57_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s56_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s57_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s56_(X,"t*") .


% sh:minCount 0 for bnode_80c78f8efd564dc7ae660f1dd6f4285134
s58_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s58_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s59_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s58_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s59_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s58_(X,"t*") .


% universal for bnode_80c78f8efd564dc7ae660f1dd6f4285134
s60_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
s61_(X,"f"):-s60_(X,"t*") .
s61_(X,"t*"):-s60_(X,"f") .
d_hasStatus_(X,@new(s61,X,d_hasStatus,1..1),"t"):-choose(s61,X,d_hasStatus,1) .
choose(s61,X,d_hasStatus,1);choose(s61,X,d_hasStatus,0):-s61_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s61_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s62_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s61_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s62_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s61_(X,"t*") .
s63_(X,"f"):-s62_(X,"t*") .
s63_(X,"t*"):-s62_(X,"f") .


s55_(X,"f");s58_(X,"f");s60_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"f") .
s1_(X,"f");s54_(X,"f"):-s0_(X,"f") .
s64_(X,"f"):-d_ContractComplianceShape_(X,"f") .
s65_(X,"t*"):-s64_(X,"t*") .
s66_(X,"f"):-s65_(X,"t*") .
s66_(X,"t*"):-s65_(X,"f") .
s67_(X,"f"):-s66_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*"):-s67_(X,"t*") .

s68_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
d_hasMemo_(X,@new(s68,X,d_hasMemo,1..1),"t"):-choose(s68,X,d_hasMemo,1) .
choose(s68,X,d_hasMemo,1);choose(s68,X,d_hasMemo,0):-s68_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s68_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s69_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s68_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s69_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s68_(X,"t*") .


s70_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s70_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s71_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s70_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s71_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s70_(X,"t*") .


s72_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
s73_(X,"f"):-s72_(X,"t*") .
s73_(X,"t*"):-s72_(X,"f") .
d_hasMemo_(X,@new(s73,X,d_hasMemo,1..1),"t"):-choose(s73,X,d_hasMemo,1) .
choose(s73,X,d_hasMemo,1);choose(s73,X,d_hasMemo,0):-s73_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s73_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s74_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s73_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s74_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s73_(X,"t*") .
s75_(X,"f"):-s74_(X,"t*") .
s75_(X,"t*"):-s74_(X,"f") .


s68_(X,"f");s70_(X,"f");s72_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*"):-s67_(X,"t*") .

s76_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
d_hasMemo_(X,@new(s76,X,d_hasMemo,1..1),"t"):-choose(s76,X,d_hasMemo,1) .
choose(s76,X,d_hasMemo,1);choose(s76,X,d_hasMemo,0):-s76_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s76_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s77_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s76_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s77_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s76_(X,"t*") .


s78_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s78_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s79_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s78_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s79_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s78_(X,"t*") .


s80_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
s81_(X,"f"):-s80_(X,"t*") .
s81_(X,"t*"):-s80_(X,"f") .
d_hasMemo_(X,@new(s81,X,d_hasMemo,1..1),"t"):-choose(s81,X,d_hasMemo,1) .
choose(s81,X,d_hasMemo,1);choose(s81,X,d_hasMemo,0):-s81_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s81_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s82_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s81_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s82_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s81_(X,"t*") .
s83_(X,"f"):-s82_(X,"t*") .
s83_(X,"t*"):-s82_(X,"f") .


s76_(X,"f");s78_(X,"f");s80_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*"):-s67_(X,"t*") .

s84_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
d_hasMemo_(X,@new(s84,X,d_hasMemo,1..1),"t"):-choose(s84,X,d_hasMemo,1) .
choose(s84,X,d_hasMemo,1);choose(s84,X,d_hasMemo,0):-s84_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s84_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s85_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s84_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s85_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s84_(X,"t*") .


s86_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s86_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s87_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s86_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s87_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s86_(X,"t*") .


s88_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
s89_(X,"f"):-s88_(X,"t*") .
s89_(X,"t*"):-s88_(X,"f") .
d_hasMemo_(X,@new(s89,X,d_hasMemo,1..1),"t"):-choose(s89,X,d_hasMemo,1) .
choose(s89,X,d_hasMemo,1);choose(s89,X,d_hasMemo,0):-s89_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s89_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s90_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s89_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s90_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s89_(X,"t*") .
s91_(X,"f"):-s90_(X,"t*") .
s91_(X,"t*"):-s90_(X,"f") .


s84_(X,"f");s86_(X,"f");s88_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*"):-s67_(X,"t*") .

s92_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
d_hasStatus_(X,@new(s92,X,d_hasStatus,1..1),"t"):-choose(s92,X,d_hasStatus,1) .
choose(s92,X,d_hasStatus,1);choose(s92,X,d_hasStatus,0):-s92_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s92_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s93_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s92_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s93_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s92_(X,"t*") .


s94_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s94_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s95_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s94_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s95_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s94_(X,"t*") .


s96_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
s97_(X,"f"):-s96_(X,"t*") .
s97_(X,"t*"):-s96_(X,"f") .
d_hasStatus_(X,@new(s97,X,d_hasStatus,1..1),"t"):-choose(s97,X,d_hasStatus,1) .
choose(s97,X,d_hasStatus,1);choose(s97,X,d_hasStatus,0):-s97_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s97_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s98_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s97_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s98_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s97_(X,"t*") .
s99_(X,"f"):-s98_(X,"t*") .
s99_(X,"t*"):-s98_(X,"f") .


s92_(X,"f");s94_(X,"f");s96_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"f"):-s67_(X,"f") .
s100_(X,"f"):-s66_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*"):-s100_(X,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"f"):-s100_(X,"f") .

s101_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
s102_(X,"f"):-s101_(X,"t*") .
s102_(X,"t*"):-s101_(X,"f") .
d_hasStatus_(X,@new(s102,X,d_hasStatus,1..1),"t"):-choose(s102,X,d_hasStatus,1) .
choose(s102,X,d_hasStatus,1);choose(s102,X,d_hasStatus,0):-s102_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s102_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s103_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s102_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s103_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s102_(X,"t*") .


s104_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s104_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s105_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s104_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s105_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s104_(X,"t*") .


s106_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
s107_(X,"f"):-s106_(X,"t*") .
s107_(X,"t*"):-s106_(X,"f") .
d_hasStatus_(X,@new(s107,X,d_hasStatus,1..1),"t"):-choose(s107,X,d_hasStatus,1) .
choose(s107,X,d_hasStatus,1);choose(s107,X,d_hasStatus,0):-s107_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s107_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s108_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s107_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s108_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s107_(X,"t*") .
s109_(X,"f"):-s108_(X,"t*") .
s109_(X,"t*"):-s108_(X,"f") .


s101_(X,"f");s104_(X,"f");s106_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"f") .
s67_(X,"t*");s100_(X,"t*"):-s66_(X,"t*") .
s110_(X,"t*"):-s64_(X,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*"):-s110_(X,"t*") .

s111_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
s112_(X,"f"):-s111_(X,"t*") .
s112_(X,"t*"):-s111_(X,"f") .
d_hasTerm_(X,@new(s112,X,d_hasTerm,1..1),"t"):-choose(s112,X,d_hasTerm,1) .
choose(s112,X,d_hasTerm,1);choose(s112,X,d_hasTerm,0):-s112_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s112_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s113_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s112_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s113_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s112_(X,"t*") .


s114_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s114_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s115_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s114_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
0 {s115_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s114_(X,"t*") .


s116_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
s117_(X,"f"):-s116_(X,"t*") .
s117_(X,"t*"):-s116_(X,"f") .
d_hasTerm_(X,@new(s117,X,d_hasTerm,1..1),"t"):-choose(s117,X,d_hasTerm,1) .
choose(s117,X,d_hasTerm,1);choose(s117,X,d_hasTerm,0):-s117_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s117_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s118_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s117_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s118_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s117_(X,"t*") .
s119_(X,"f"):-s118_(X,"t*") .
s119_(X,"t*"):-s118_(X,"f") .


s111_(X,"f");s114_(X,"f");s116_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*"):-s110_(X,"t*") .

s120_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
d_hasStatus_(X,@new(s120,X,d_hasStatus,1..1),"t"):-choose(s120,X,d_hasStatus,1) .
choose(s120,X,d_hasStatus,1);choose(s120,X,d_hasStatus,0):-s120_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s120_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s121_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s120_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s121_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s120_(X,"t*") .


s122_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s122_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s123_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s122_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s123_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s122_(X,"t*") .


s124_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
s125_(X,"f"):-s124_(X,"t*") .
s125_(X,"t*"):-s124_(X,"f") .
d_hasStatus_(X,@new(s125,X,d_hasStatus,1..1),"t"):-choose(s125,X,d_hasStatus,1) .
choose(s125,X,d_hasStatus,1);choose(s125,X,d_hasStatus,0):-s125_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s125_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s126_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s125_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s126_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s125_(X,"t*") .
s127_(X,"f"):-s126_(X,"t*") .
s127_(X,"t*"):-s126_(X,"f") .


s120_(X,"f");s122_(X,"f");s124_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"f"):-s110_(X,"f") .
s65_(X,"f");s110_(X,"f"):-s64_(X,"f") .
s128_(X,"f"):-d_ContractComplianceShape_(X,"f") .
s129_(X,"t*"):-s128_(X,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*"):-s129_(X,"t*") .

s130_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
d_hasMemo_(X,@new(s130,X,d_hasMemo,1..1),"t"):-choose(s130,X,d_hasMemo,1) .
choose(s130,X,d_hasMemo,1);choose(s130,X,d_hasMemo,0):-s130_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s130_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s131_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s130_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s131_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s130_(X,"t*") .


s132_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s132_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s133_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s132_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s133_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s132_(X,"t*") .


s134_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"t*") .
s135_(X,"f"):-s134_(X,"t*") .
s135_(X,"t*"):-s134_(X,"f") .
d_hasMemo_(X,@new(s135,X,d_hasMemo,1..1),"t"):-choose(s135,X,d_hasMemo,1) .
choose(s135,X,d_hasMemo,1);choose(s135,X,d_hasMemo,0):-s135_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s135_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s136_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s135_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s136_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s135_(X,"t*") .
s137_(X,"f"):-s136_(X,"t*") .
s137_(X,"t*"):-s136_(X,"f") .


s130_(X,"f");s132_(X,"f");s134_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*"):-s129_(X,"t*") .

s138_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
d_hasMemo_(X,@new(s138,X,d_hasMemo,1..1),"t"):-choose(s138,X,d_hasMemo,1) .
choose(s138,X,d_hasMemo,1);choose(s138,X,d_hasMemo,0):-s138_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s138_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s139_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s138_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s139_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s138_(X,"t*") .


s140_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s140_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s141_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s140_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s141_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s140_(X,"t*") .


s142_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"t*") .
s143_(X,"f"):-s142_(X,"t*") .
s143_(X,"t*"):-s142_(X,"f") .
d_hasMemo_(X,@new(s143,X,d_hasMemo,1..1),"t"):-choose(s143,X,d_hasMemo,1) .
choose(s143,X,d_hasMemo,1);choose(s143,X,d_hasMemo,0):-s143_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s143_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s144_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s143_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s144_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s143_(X,"t*") .
s145_(X,"f"):-s144_(X,"t*") .
s145_(X,"t*"):-s144_(X,"f") .


s138_(X,"f");s140_(X,"f");s142_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*"):-s129_(X,"t*") .

s146_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
d_hasMemo_(X,@new(s146,X,d_hasMemo,1..1),"t"):-choose(s146,X,d_hasMemo,1) .
choose(s146,X,d_hasMemo,1);choose(s146,X,d_hasMemo,0):-s146_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s146_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s147_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s146_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s147_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s146_(X,"t*") .


s148_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s148_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s149_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s148_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s149_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s148_(X,"t*") .


s150_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"t*") .
s151_(X,"f"):-s150_(X,"t*") .
s151_(X,"t*"):-s150_(X,"f") .
d_hasMemo_(X,@new(s151,X,d_hasMemo,1..1),"t"):-choose(s151,X,d_hasMemo,1) .
choose(s151,X,d_hasMemo,1);choose(s151,X,d_hasMemo,0):-s151_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s151_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s152_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s151_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s152_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s151_(X,"t*") .
s153_(X,"f"):-s152_(X,"t*") .
s153_(X,"t*"):-s152_(X,"f") .


s146_(X,"f");s148_(X,"f");s150_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*"):-s129_(X,"t*") .

s154_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
d_hasStatus_(X,@new(s154,X,d_hasStatus,1..1),"t"):-choose(s154,X,d_hasStatus,1) .
choose(s154,X,d_hasStatus,1);choose(s154,X,d_hasStatus,0):-s154_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s154_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s155_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s154_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s155_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s154_(X,"t*") .


s156_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s156_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s157_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s156_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s157_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s156_(X,"t*") .


s158_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"t*") .
s159_(X,"f"):-s158_(X,"t*") .
s159_(X,"t*"):-s158_(X,"f") .
d_hasStatus_(X,@new(s159,X,d_hasStatus,1..1),"t"):-choose(s159,X,d_hasStatus,1) .
choose(s159,X,d_hasStatus,1);choose(s159,X,d_hasStatus,0):-s159_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s159_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s160_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s159_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s160_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s159_(X,"t*") .
s161_(X,"f"):-s160_(X,"t*") .
s161_(X,"t*"):-s160_(X,"f") .


s154_(X,"f");s156_(X,"f");s158_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285127_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285126_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285125_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285124_(X,"f"):-s129_(X,"f") .
s162_(X,"t*"):-s128_(X,"t*") .
s163_(X,"f"):-s162_(X,"t*") .
s163_(X,"t*"):-s162_(X,"f") .
s164_(X,"f"):-s163_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*"):-s164_(X,"t*") .
bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"f"):-s164_(X,"f") .

s165_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
s166_(X,"f"):-s165_(X,"t*") .
s166_(X,"t*"):-s165_(X,"f") .
d_hasStatus_(X,@new(s166,X,d_hasStatus,1..1),"t"):-choose(s166,X,d_hasStatus,1) .
choose(s166,X,d_hasStatus,1);choose(s166,X,d_hasStatus,0):-s166_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s166_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s167_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s166_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s167_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s166_(X,"t*") .


s168_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s168_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s169_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s168_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s169_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s168_(X,"t*") .


s170_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"t*") .
s171_(X,"f"):-s170_(X,"t*") .
s171_(X,"t*"):-s170_(X,"f") .
d_hasStatus_(X,@new(s171,X,d_hasStatus,1..1),"t"):-choose(s171,X,d_hasStatus,1) .
choose(s171,X,d_hasStatus,1);choose(s171,X,d_hasStatus,0):-s171_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s171_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s172_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s171_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s172_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s171_(X,"t*") .
s173_(X,"f"):-s172_(X,"t*") .
s173_(X,"t*"):-s172_(X,"f") .


s165_(X,"f");s168_(X,"f");s170_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285134_(X,"f") .
s174_(X,"f"):-s163_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*"):-s174_(X,"t*") .

s175_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
s176_(X,"f"):-s175_(X,"t*") .
s176_(X,"t*"):-s175_(X,"f") .
d_hasTerm_(X,@new(s176,X,d_hasTerm,1..1),"t"):-choose(s176,X,d_hasTerm,1) .
choose(s176,X,d_hasTerm,1);choose(s176,X,d_hasTerm,0):-s176_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s176_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s177_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s176_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s177_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s176_(X,"t*") .


s178_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s178_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s179_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s178_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
0 {s179_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s178_(X,"t*") .


s180_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"t*") .
s181_(X,"f"):-s180_(X,"t*") .
s181_(X,"t*"):-s180_(X,"f") .
d_hasTerm_(X,@new(s181,X,d_hasTerm,1..1),"t"):-choose(s181,X,d_hasTerm,1) .
choose(s181,X,d_hasTerm,1);choose(s181,X,d_hasTerm,0):-s181_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s181_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s182_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s181_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s182_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s181_(X,"t*") .
s183_(X,"f"):-s182_(X,"t*") .
s183_(X,"t*"):-s182_(X,"f") .


s175_(X,"f");s178_(X,"f");s180_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*"):-s174_(X,"t*") .

s184_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
d_hasStatus_(X,@new(s184,X,d_hasStatus,1..1),"t"):-choose(s184,X,d_hasStatus,1) .
choose(s184,X,d_hasStatus,1);choose(s184,X,d_hasStatus,0):-s184_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s184_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s185_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s184_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s185_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s184_(X,"t*") .


s186_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s186_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s187_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s186_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s187_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s186_(X,"t*") .


s188_(X,"t*"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"t*") .
s189_(X,"f"):-s188_(X,"t*") .
s189_(X,"t*"):-s188_(X,"f") .
d_hasStatus_(X,@new(s189,X,d_hasStatus,1..1),"t"):-choose(s189,X,d_hasStatus,1) .
choose(s189,X,d_hasStatus,1);choose(s189,X,d_hasStatus,0):-s189_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s189_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s190_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s189_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s190_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s189_(X,"t*") .
s191_(X,"f"):-s190_(X,"t*") .
s191_(X,"t*"):-s190_(X,"f") .


s184_(X,"f");s186_(X,"f");s188_(X,"f"):-bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285131_(X,"f");bnode_80c78f8efd564dc7ae660f1dd6f4285130_(X,"f"):-s174_(X,"f") .
s164_(X,"t*");s174_(X,"t*"):-s163_(X,"t*") .
s129_(X,"f");s162_(X,"f"):-s128_(X,"f") .
s0_(X,"t*");s64_(X,"t*");s128_(X,"t*"):-d_ContractComplianceShape_(X,"t*") .

% Interpretation Rules

d_hasMemo_(X,Y,"t**"):-d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285127_st_(X,Y,"t**"):-d_hasMemo_(X,Y,"t**"),bnode_80c78f8efd564dc7ae660f1dd6f4285127_st_(X,Y,"t*"),not bnode_80c78f8efd564dc7ae660f1dd6f4285127_st_(X,Y,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285126_st_(X,Y,"t**"):-d_hasMemo_(X,Y,"t**"),bnode_80c78f8efd564dc7ae660f1dd6f4285126_st_(X,Y,"t*"),not bnode_80c78f8efd564dc7ae660f1dd6f4285126_st_(X,Y,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285125_st_(X,Y,"t**"):-d_hasMemo_(X,Y,"t**"),bnode_80c78f8efd564dc7ae660f1dd6f4285125_st_(X,Y,"t*"),not bnode_80c78f8efd564dc7ae660f1dd6f4285125_st_(X,Y,"f") .
d_hasStatus_(X,Y,"t**"):-d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285124_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_80c78f8efd564dc7ae660f1dd6f4285124_st_(X,Y,"t*"),not bnode_80c78f8efd564dc7ae660f1dd6f4285124_st_(X,Y,"f") .
d_hasTerm_(X,Y,"t**"):-d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285131_st_(X,Y,"t**"):-d_hasTerm_(X,Y,"t**"),bnode_80c78f8efd564dc7ae660f1dd6f4285131_st_(X,Y,"t*"),not bnode_80c78f8efd564dc7ae660f1dd6f4285131_st_(X,Y,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285130_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_80c78f8efd564dc7ae660f1dd6f4285130_st_(X,Y,"t*"),not bnode_80c78f8efd564dc7ae660f1dd6f4285130_st_(X,Y,"f") .
bnode_80c78f8efd564dc7ae660f1dd6f4285134_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_80c78f8efd564dc7ae660f1dd6f4285134_st_(X,Y,"t*"),not bnode_80c78f8efd564dc7ae660f1dd6f4285134_st_(X,Y,"f") .

% Program Constraints

:-d_hasMemo_(X,Y,"t"),d_hasMemo_(X,Y,"f") .
:-s5_(X,"t*"),X!="d_MemoC" .
:-s5_(X,"f"),X="d_MemoC" .
:-s7_(X,"f") .
:-s11_(X,"f") .
:-s13_(X,"t*"),X!="d_MemoB" .
:-s13_(X,"f"),X="d_MemoB" .
:-s15_(X,"f") .
:-s19_(X,"f") .
:-s21_(X,"t*"),X!="d_MemoA" .
:-s21_(X,"f"),X="d_MemoA" .
:-s23_(X,"f") .
:-s27_(X,"f") .
:-d_hasStatus_(X,Y,"t"),d_hasStatus_(X,Y,"f") .
:-s29_(X,"t*"),X!="d_Active" .
:-s29_(X,"f"),X="d_Active" .
:-s31_(X,"f") .
:-s35_(X,"f") .
:-d_hasTerm_(X,Y,"t"),d_hasTerm_(X,Y,"f") .
:-s39_(X,"f") .
:-s41_(X,"f") .
:-s45_(X,"f") .
:-s47_(X,"t*"),X!="d_Terminated" .
:-s47_(X,"f"),X="d_Terminated" .
:-s49_(X,"f") .
:-s53_(X,"f") .
:-s57_(X,"f") .
:-s59_(X,"f") .
:-s63_(X,"f") .
:-s69_(X,"t*"),X!="d_MemoC" .
:-s69_(X,"f"),X="d_MemoC" .
:-s71_(X,"f") .
:-s75_(X,"f") .
:-s77_(X,"t*"),X!="d_MemoB" .
:-s77_(X,"f"),X="d_MemoB" .
:-s79_(X,"f") .
:-s83_(X,"f") .
:-s85_(X,"t*"),X!="d_MemoA" .
:-s85_(X,"f"),X="d_MemoA" .
:-s87_(X,"f") .
:-s91_(X,"f") .
:-s93_(X,"t*"),X!="d_Active" .
:-s93_(X,"f"),X="d_Active" .
:-s95_(X,"f") .
:-s99_(X,"f") .
:-s103_(X,"f") .
:-s105_(X,"f") .
:-s109_(X,"f") .
:-s113_(X,"f") .
:-s115_(X,"f") .
:-s119_(X,"f") .
:-s121_(X,"t*"),X!="d_Terminated" .
:-s121_(X,"f"),X="d_Terminated" .
:-s123_(X,"f") .
:-s127_(X,"f") .
:-s131_(X,"t*"),X!="d_MemoC" .
:-s131_(X,"f"),X="d_MemoC" .
:-s133_(X,"f") .
:-s137_(X,"f") .
:-s139_(X,"t*"),X!="d_MemoB" .
:-s139_(X,"f"),X="d_MemoB" .
:-s141_(X,"f") .
:-s145_(X,"f") .
:-s147_(X,"t*"),X!="d_MemoA" .
:-s147_(X,"f"),X="d_MemoA" .
:-s149_(X,"f") .
:-s153_(X,"f") .
:-s155_(X,"t*"),X!="d_Active" .
:-s155_(X,"f"),X="d_Active" .
:-s157_(X,"f") .
:-s161_(X,"f") .
:-s167_(X,"f") .
:-s169_(X,"f") .
:-s173_(X,"f") .
:-s177_(X,"f") .
:-s179_(X,"f") .
:-s183_(X,"f") .
:-s185_(X,"t*"),X!="d_Terminated" .
:-s185_(X,"f"),X="d_Terminated" .
:-s187_(X,"f") .
:-s191_(X,"f") .

% Change Set Rules

add(d_hasMemo(X,Y)):-d_hasMemo_(X,Y,"t**"),not d_hasMemo(X,Y) .
del(d_hasMemo(X,Y)):-d_hasMemo_(X,Y,"f"),d_hasMemo(X,Y) .
#minimize { 1@1,X,Y: d_hasMemo_(X,Y,"t"), const(Y) } .
add(d_hasStatus(X,Y)):-d_hasStatus_(X,Y,"t**"),not d_hasStatus(X,Y) .
del(d_hasStatus(X,Y)):-d_hasStatus_(X,Y,"f"),d_hasStatus(X,Y) .
#minimize { 1@1,X,Y: d_hasStatus_(X,Y,"t"), const(Y) } .
add(d_hasTerm(X,Y)):-d_hasTerm_(X,Y,"t**"),not d_hasTerm(X,Y) .
del(d_hasTerm(X,Y)):-d_hasTerm_(X,Y,"f"),d_hasTerm(X,Y) .
#minimize { 1@1,X,Y: d_hasTerm_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 100@2,A: add(A); 1@2,D: del(D) } .
#minimize { 1@4,X,S: skipTarget(X,S) } .

% Repair Strategy Rules

#maximize { 1@3,X: add(d_hasStatus(X,"d_Terminated")) } .
#maximize { 1@3,X: add(d_hasStatus(X,"d_Active")) } .

% Program Functions

#show actualTarget/2 .
#show skipTarget/2 .
#show add/1 .
#show del/1 .


#script (lua)
function new(S, X, E, C)
local x = tostring(S) .. tostring(X) .. tostring(E) .. tostring(C)
local result = 0
for i = 1, string.len(x) do
result = result + string.byte(x,i)
end
return tostring('new_' .. result)
end
#end .


#script (lua)
function gt(X,Y)
if isNew(X) then return "new" end
local x,y = getNumbers(X,Y)
if x==nil or y==nil then return "f" end
if x>y then return "t" else return "f" end
end

function lt(X,Y)
if isNew(X) then return "new" end
local x,y = getNumbers(X,Y)
if x==nil or y==nil then return "f" end
if x<y then return "t" else return "f" end
end

function geq(X,Y)
if isNew(X) then return "new" end
local x,y = getNumbers(X,Y)
if x==nil or y==nil then return "f" end
if x>=y then return "t" else return "f" end
end

function leq(X,Y)
if isNew(X) then return "new" end
local x,y = getNumbers(X,Y)
if x==nil or y==nil then return "f" end
if x<=y then return "t" else return "f" end
end

function getNumbers(X,Y)
local x,_ = string.gsub(tostring(X),"\"","")
local y,_ = string.gsub(tostring(Y),"\"","")
local xn = tonumber(x)
local yn = tonumber(y)
return xn,yn
end

function isNew(X)
return string.match(tostring(X), '^"new')
end
#end .
