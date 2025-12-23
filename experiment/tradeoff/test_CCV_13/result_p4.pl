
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

d_hasStatus_(X,Y,"t*"):-d_hasStatus(X,Y) .
d_hasStatus_(X,Y,"t*"):-d_hasStatus_(X,Y,"t") .
bnode_94f69795baf04bf39e19771496b2bedb22_st_(X,Y,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,_),d_hasStatus_(X,Y,"t*") .
d_hasTerm_(X,Y,"t*"):-d_hasTerm(X,Y) .
d_hasTerm_(X,Y,"t*"):-d_hasTerm_(X,Y,"t") .
bnode_94f69795baf04bf39e19771496b2bedb23_st_(X,Y,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,_),d_hasTerm_(X,Y,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb26_st_(X,Y,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,_),d_hasStatus_(X,Y,"t*") .
d_hasMemo_(X,Y,"t*"):-d_hasMemo(X,Y) .
d_hasMemo_(X,Y,"t*"):-d_hasMemo_(X,Y,"t") .
bnode_94f69795baf04bf39e19771496b2bedb17_st_(X,Y,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,_),d_hasMemo_(X,Y,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb18_st_(X,Y,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,_),d_hasMemo_(X,Y,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb19_st_(X,Y,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,_),d_hasMemo_(X,Y,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb16_st_(X,Y,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,_),d_hasStatus_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-d_ContractComplianceShape_(X,"f") .
s1_(X,"t*"):-s0_(X,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*"):-s1_(X,"t*") .

s2_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
d_hasStatus_(X,@new(s2,X,d_hasStatus,1..1),"t"):-choose(s2,X,d_hasStatus,1) .
choose(s2,X,d_hasStatus,1);choose(s2,X,d_hasStatus,0):-s2_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s2_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s3_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s2_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
d_hasStatus_(X,Y,"f"):-d_hasStatus_(X,Y,"t*"),d_hasStatus_(X,Y,"f") .
1 {s3_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s2_(X,"t*") .


% sh:minCount 0 for bnode_94f69795baf04bf39e19771496b2bedb22
s4_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s4_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s5_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s5_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s4_(X,"t*") .


% universal for bnode_94f69795baf04bf39e19771496b2bedb22
s6_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
s7_(X,"f"):-s6_(X,"t*") .
s7_(X,"t*"):-s6_(X,"f") .
d_hasStatus_(X,@new(s7,X,d_hasStatus,1..1),"t"):-choose(s7,X,d_hasStatus,1) .
choose(s7,X,d_hasStatus,1);choose(s7,X,d_hasStatus,0):-s7_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s7_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s8_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s7_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s8_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s7_(X,"t*") .
s9_(X,"f"):-s8_(X,"t*") .
s9_(X,"t*"):-s8_(X,"f") .


s2_(X,"f");s4_(X,"f");s6_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*"):-s1_(X,"t*") .

% sh:maxCount 0 for bnode_94f69795baf04bf39e19771496b2bedb23
s10_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
s11_(X,"f"):-s10_(X,"t*") .
s11_(X,"t*"):-s10_(X,"f") .
d_hasTerm_(X,@new(s11,X,d_hasTerm,1..1),"t"):-choose(s11,X,d_hasTerm,1) .
choose(s11,X,d_hasTerm,1);choose(s11,X,d_hasTerm,0):-s11_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s11_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s12_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s11_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
d_hasTerm_(X,Y,"f"):-d_hasTerm_(X,Y,"t*"),d_hasTerm_(X,Y,"f") .
1 {s12_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s11_(X,"t*") .


% sh:minCount 0 for bnode_94f69795baf04bf39e19771496b2bedb23
s13_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s13_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s14_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s13_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
0 {s14_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s13_(X,"t*") .


% universal for bnode_94f69795baf04bf39e19771496b2bedb23
s15_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
s16_(X,"f"):-s15_(X,"t*") .
s16_(X,"t*"):-s15_(X,"f") .
d_hasTerm_(X,@new(s16,X,d_hasTerm,1..1),"t"):-choose(s16,X,d_hasTerm,1) .
choose(s16,X,d_hasTerm,1);choose(s16,X,d_hasTerm,0):-s16_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s16_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s17_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s16_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s17_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s16_(X,"t*") .
s18_(X,"f"):-s17_(X,"t*") .
s18_(X,"t*"):-s17_(X,"f") .


s10_(X,"f");s13_(X,"f");s15_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb22_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb23_(X,"f"):-s1_(X,"f") .
s19_(X,"t*"):-s0_(X,"t*") .
s20_(X,"f"):-s19_(X,"t*") .
s20_(X,"t*"):-s19_(X,"f") .
s21_(X,"f"):-s20_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*"):-s21_(X,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb26_(X,"f"):-s21_(X,"f") .

% sh:maxCount 0 for bnode_94f69795baf04bf39e19771496b2bedb26
s22_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
s23_(X,"f"):-s22_(X,"t*") .
s23_(X,"t*"):-s22_(X,"f") .
d_hasStatus_(X,@new(s23,X,d_hasStatus,1..1),"t"):-choose(s23,X,d_hasStatus,1) .
choose(s23,X,d_hasStatus,1);choose(s23,X,d_hasStatus,0):-s23_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s23_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s24_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s23_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s24_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s23_(X,"t*") .


% sh:minCount 0 for bnode_94f69795baf04bf39e19771496b2bedb26
s25_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s25_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s26_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s25_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s26_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s25_(X,"t*") .


% universal for bnode_94f69795baf04bf39e19771496b2bedb26
s27_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
s28_(X,"f"):-s27_(X,"t*") .
s28_(X,"t*"):-s27_(X,"f") .
d_hasStatus_(X,@new(s28,X,d_hasStatus,1..1),"t"):-choose(s28,X,d_hasStatus,1) .
choose(s28,X,d_hasStatus,1);choose(s28,X,d_hasStatus,0):-s28_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s28_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s29_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s28_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s29_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s28_(X,"t*") .
s30_(X,"f"):-s29_(X,"t*") .
s30_(X,"t*"):-s29_(X,"f") .


s22_(X,"f");s25_(X,"f");s27_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"f") .
s31_(X,"f"):-s20_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*"):-s31_(X,"t*") .

s32_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
d_hasMemo_(X,@new(s32,X,d_hasMemo,1..1),"t"):-choose(s32,X,d_hasMemo,1) .
choose(s32,X,d_hasMemo,1);choose(s32,X,d_hasMemo,0):-s32_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s32_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s33_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s32_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
d_hasMemo_(X,Y,"f"):-d_hasMemo_(X,Y,"t*"),d_hasMemo_(X,Y,"f") .
1 {s33_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s32_(X,"t*") .


% sh:minCount 0 for bnode_94f69795baf04bf39e19771496b2bedb17
s34_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s34_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s35_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s34_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s35_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s34_(X,"t*") .


% universal for bnode_94f69795baf04bf39e19771496b2bedb17
s36_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
s37_(X,"f"):-s36_(X,"t*") .
s37_(X,"t*"):-s36_(X,"f") .
d_hasMemo_(X,@new(s37,X,d_hasMemo,1..1),"t"):-choose(s37,X,d_hasMemo,1) .
choose(s37,X,d_hasMemo,1);choose(s37,X,d_hasMemo,0):-s37_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s37_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s38_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s37_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s38_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s37_(X,"t*") .
s39_(X,"f"):-s38_(X,"t*") .
s39_(X,"t*"):-s38_(X,"f") .


s32_(X,"f");s34_(X,"f");s36_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*"):-s31_(X,"t*") .

s40_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
d_hasMemo_(X,@new(s40,X,d_hasMemo,1..1),"t"):-choose(s40,X,d_hasMemo,1) .
choose(s40,X,d_hasMemo,1);choose(s40,X,d_hasMemo,0):-s40_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s40_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s41_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s40_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s41_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s40_(X,"t*") .


% sh:minCount 0 for bnode_94f69795baf04bf39e19771496b2bedb18
s42_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s42_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s43_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s42_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s43_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s42_(X,"t*") .


% universal for bnode_94f69795baf04bf39e19771496b2bedb18
s44_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
s45_(X,"f"):-s44_(X,"t*") .
s45_(X,"t*"):-s44_(X,"f") .
d_hasMemo_(X,@new(s45,X,d_hasMemo,1..1),"t"):-choose(s45,X,d_hasMemo,1) .
choose(s45,X,d_hasMemo,1);choose(s45,X,d_hasMemo,0):-s45_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s45_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s46_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s45_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s46_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s45_(X,"t*") .
s47_(X,"f"):-s46_(X,"t*") .
s47_(X,"t*"):-s46_(X,"f") .


s40_(X,"f");s42_(X,"f");s44_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*"):-s31_(X,"t*") .

s48_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
d_hasMemo_(X,@new(s48,X,d_hasMemo,1..1),"t"):-choose(s48,X,d_hasMemo,1) .
choose(s48,X,d_hasMemo,1);choose(s48,X,d_hasMemo,0):-s48_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s48_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s49_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s48_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s49_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s48_(X,"t*") .


% sh:minCount 0 for bnode_94f69795baf04bf39e19771496b2bedb19
s50_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s50_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s51_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s50_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s51_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s50_(X,"t*") .


% universal for bnode_94f69795baf04bf39e19771496b2bedb19
s52_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
s53_(X,"f"):-s52_(X,"t*") .
s53_(X,"t*"):-s52_(X,"f") .
d_hasMemo_(X,@new(s53,X,d_hasMemo,1..1),"t"):-choose(s53,X,d_hasMemo,1) .
choose(s53,X,d_hasMemo,1);choose(s53,X,d_hasMemo,0):-s53_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s53_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s54_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s53_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s54_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s53_(X,"t*") .
s55_(X,"f"):-s54_(X,"t*") .
s55_(X,"t*"):-s54_(X,"f") .


s48_(X,"f");s50_(X,"f");s52_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*"):-s31_(X,"t*") .

s56_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
d_hasStatus_(X,@new(s56,X,d_hasStatus,1..1),"t"):-choose(s56,X,d_hasStatus,1) .
choose(s56,X,d_hasStatus,1);choose(s56,X,d_hasStatus,0):-s56_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s56_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s57_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s56_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s57_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s56_(X,"t*") .


% sh:minCount 0 for bnode_94f69795baf04bf39e19771496b2bedb16
s58_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s58_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s59_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s58_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s59_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s58_(X,"t*") .


% universal for bnode_94f69795baf04bf39e19771496b2bedb16
s60_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
s61_(X,"f"):-s60_(X,"t*") .
s61_(X,"t*"):-s60_(X,"f") .
d_hasStatus_(X,@new(s61,X,d_hasStatus,1..1),"t"):-choose(s61,X,d_hasStatus,1) .
choose(s61,X,d_hasStatus,1);choose(s61,X,d_hasStatus,0):-s61_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s61_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s62_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s61_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s62_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s61_(X,"t*") .
s63_(X,"f"):-s62_(X,"t*") .
s63_(X,"t*"):-s62_(X,"f") .


s56_(X,"f");s58_(X,"f");s60_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb17_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb18_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb19_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb16_(X,"f"):-s31_(X,"f") .
s21_(X,"t*");s31_(X,"t*"):-s20_(X,"t*") .
s1_(X,"f");s19_(X,"f"):-s0_(X,"f") .
s64_(X,"f"):-d_ContractComplianceShape_(X,"f") .
s65_(X,"t*"):-s64_(X,"t*") .
s66_(X,"f"):-s65_(X,"t*") .
s66_(X,"t*"):-s65_(X,"f") .
s67_(X,"f"):-s66_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*"):-s67_(X,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb26_(X,"f"):-s67_(X,"f") .

s68_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
s69_(X,"f"):-s68_(X,"t*") .
s69_(X,"t*"):-s68_(X,"f") .
d_hasStatus_(X,@new(s69,X,d_hasStatus,1..1),"t"):-choose(s69,X,d_hasStatus,1) .
choose(s69,X,d_hasStatus,1);choose(s69,X,d_hasStatus,0):-s69_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s69_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s70_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s69_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s70_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s69_(X,"t*") .


s71_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s71_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s72_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s71_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s72_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s71_(X,"t*") .


s73_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
s74_(X,"f"):-s73_(X,"t*") .
s74_(X,"t*"):-s73_(X,"f") .
d_hasStatus_(X,@new(s74,X,d_hasStatus,1..1),"t"):-choose(s74,X,d_hasStatus,1) .
choose(s74,X,d_hasStatus,1);choose(s74,X,d_hasStatus,0):-s74_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s74_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s75_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s74_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s75_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s74_(X,"t*") .
s76_(X,"f"):-s75_(X,"t*") .
s76_(X,"t*"):-s75_(X,"f") .


s68_(X,"f");s71_(X,"f");s73_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"f") .
s77_(X,"f"):-s66_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*"):-s77_(X,"t*") .

s78_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
d_hasStatus_(X,@new(s78,X,d_hasStatus,1..1),"t"):-choose(s78,X,d_hasStatus,1) .
choose(s78,X,d_hasStatus,1);choose(s78,X,d_hasStatus,0):-s78_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s78_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s79_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s78_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s79_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s78_(X,"t*") .


s80_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s80_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s81_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s80_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s81_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s80_(X,"t*") .


s82_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
s83_(X,"f"):-s82_(X,"t*") .
s83_(X,"t*"):-s82_(X,"f") .
d_hasStatus_(X,@new(s83,X,d_hasStatus,1..1),"t"):-choose(s83,X,d_hasStatus,1) .
choose(s83,X,d_hasStatus,1);choose(s83,X,d_hasStatus,0):-s83_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s83_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s84_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s83_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s84_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s83_(X,"t*") .
s85_(X,"f"):-s84_(X,"t*") .
s85_(X,"t*"):-s84_(X,"f") .


s78_(X,"f");s80_(X,"f");s82_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*"):-s77_(X,"t*") .

s86_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s86_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s87_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s86_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
0 {s87_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s86_(X,"t*") .


s88_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
s89_(X,"f"):-s88_(X,"t*") .
s89_(X,"t*"):-s88_(X,"f") .
d_hasTerm_(X,@new(s89,X,d_hasTerm,1..1),"t"):-choose(s89,X,d_hasTerm,1) .
choose(s89,X,d_hasTerm,1);choose(s89,X,d_hasTerm,0):-s89_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s89_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s90_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s89_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s90_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s89_(X,"t*") .


s91_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
s92_(X,"f"):-s91_(X,"t*") .
s92_(X,"t*"):-s91_(X,"f") .
d_hasTerm_(X,@new(s92,X,d_hasTerm,1..1),"t"):-choose(s92,X,d_hasTerm,1) .
choose(s92,X,d_hasTerm,1);choose(s92,X,d_hasTerm,0):-s92_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s92_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s93_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s92_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s93_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s92_(X,"t*") .
s94_(X,"f"):-s93_(X,"t*") .
s94_(X,"t*"):-s93_(X,"f") .


s86_(X,"f");s88_(X,"f");s91_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb22_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb23_(X,"f"):-s77_(X,"f") .
s67_(X,"t*");s77_(X,"t*"):-s66_(X,"t*") .
s95_(X,"t*"):-s64_(X,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*"):-s95_(X,"t*") .

s96_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
d_hasMemo_(X,@new(s96,X,d_hasMemo,1..1),"t"):-choose(s96,X,d_hasMemo,1) .
choose(s96,X,d_hasMemo,1);choose(s96,X,d_hasMemo,0):-s96_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s96_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s97_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s96_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s97_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s96_(X,"t*") .


s98_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s98_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s99_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s98_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s99_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s98_(X,"t*") .


s100_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
s101_(X,"f"):-s100_(X,"t*") .
s101_(X,"t*"):-s100_(X,"f") .
d_hasMemo_(X,@new(s101,X,d_hasMemo,1..1),"t"):-choose(s101,X,d_hasMemo,1) .
choose(s101,X,d_hasMemo,1);choose(s101,X,d_hasMemo,0):-s101_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s101_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s102_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s101_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s102_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s101_(X,"t*") .
s103_(X,"f"):-s102_(X,"t*") .
s103_(X,"t*"):-s102_(X,"f") .


s96_(X,"f");s98_(X,"f");s100_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*"):-s95_(X,"t*") .

s104_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
d_hasMemo_(X,@new(s104,X,d_hasMemo,1..1),"t"):-choose(s104,X,d_hasMemo,1) .
choose(s104,X,d_hasMemo,1);choose(s104,X,d_hasMemo,0):-s104_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s104_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s105_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s104_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s105_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s104_(X,"t*") .


s106_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s106_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s107_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s106_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s107_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s106_(X,"t*") .


s108_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
s109_(X,"f"):-s108_(X,"t*") .
s109_(X,"t*"):-s108_(X,"f") .
d_hasMemo_(X,@new(s109,X,d_hasMemo,1..1),"t"):-choose(s109,X,d_hasMemo,1) .
choose(s109,X,d_hasMemo,1);choose(s109,X,d_hasMemo,0):-s109_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s109_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s110_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s109_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s110_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s109_(X,"t*") .
s111_(X,"f"):-s110_(X,"t*") .
s111_(X,"t*"):-s110_(X,"f") .


s104_(X,"f");s106_(X,"f");s108_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*"):-s95_(X,"t*") .

s112_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
d_hasMemo_(X,@new(s112,X,d_hasMemo,1..1),"t"):-choose(s112,X,d_hasMemo,1) .
choose(s112,X,d_hasMemo,1);choose(s112,X,d_hasMemo,0):-s112_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s112_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s113_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s112_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s113_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s112_(X,"t*") .


s114_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s114_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s115_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s114_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s115_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s114_(X,"t*") .


s116_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
s117_(X,"f"):-s116_(X,"t*") .
s117_(X,"t*"):-s116_(X,"f") .
d_hasMemo_(X,@new(s117,X,d_hasMemo,1..1),"t"):-choose(s117,X,d_hasMemo,1) .
choose(s117,X,d_hasMemo,1);choose(s117,X,d_hasMemo,0):-s117_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s117_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s118_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s117_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s118_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s117_(X,"t*") .
s119_(X,"f"):-s118_(X,"t*") .
s119_(X,"t*"):-s118_(X,"f") .


s112_(X,"f");s114_(X,"f");s116_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*"):-s95_(X,"t*") .

s120_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
d_hasStatus_(X,@new(s120,X,d_hasStatus,1..1),"t"):-choose(s120,X,d_hasStatus,1) .
choose(s120,X,d_hasStatus,1);choose(s120,X,d_hasStatus,0):-s120_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s120_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s121_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s120_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s121_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s120_(X,"t*") .


s122_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s122_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s123_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s122_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s123_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s122_(X,"t*") .


s124_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
s125_(X,"f"):-s124_(X,"t*") .
s125_(X,"t*"):-s124_(X,"f") .
d_hasStatus_(X,@new(s125,X,d_hasStatus,1..1),"t"):-choose(s125,X,d_hasStatus,1) .
choose(s125,X,d_hasStatus,1);choose(s125,X,d_hasStatus,0):-s125_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s125_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s126_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s125_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s126_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s125_(X,"t*") .
s127_(X,"f"):-s126_(X,"t*") .
s127_(X,"t*"):-s126_(X,"f") .


s120_(X,"f");s122_(X,"f");s124_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb17_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb18_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb19_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb16_(X,"f"):-s95_(X,"f") .
s65_(X,"f");s95_(X,"f"):-s64_(X,"f") .
s128_(X,"f"):-d_ContractComplianceShape_(X,"f") .
s129_(X,"t*"):-s128_(X,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*"):-s129_(X,"t*") .
bnode_94f69795baf04bf39e19771496b2bedb26_(X,"f"):-s129_(X,"f") .

s130_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
s131_(X,"f"):-s130_(X,"t*") .
s131_(X,"t*"):-s130_(X,"f") .
d_hasStatus_(X,@new(s131,X,d_hasStatus,1..1),"t"):-choose(s131,X,d_hasStatus,1) .
choose(s131,X,d_hasStatus,1);choose(s131,X,d_hasStatus,0):-s131_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s131_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s132_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s131_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s132_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s131_(X,"t*") .


s133_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s133_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s134_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s133_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s134_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s133_(X,"t*") .


s135_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"t*") .
s136_(X,"f"):-s135_(X,"t*") .
s136_(X,"t*"):-s135_(X,"f") .
d_hasStatus_(X,@new(s136,X,d_hasStatus,1..1),"t"):-choose(s136,X,d_hasStatus,1) .
choose(s136,X,d_hasStatus,1);choose(s136,X,d_hasStatus,0):-s136_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s136_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s137_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s136_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s137_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s136_(X,"t*") .
s138_(X,"f"):-s137_(X,"t*") .
s138_(X,"t*"):-s137_(X,"f") .


s130_(X,"f");s133_(X,"f");s135_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb26_(X,"f") .
s139_(X,"t*"):-s128_(X,"t*") .
s140_(X,"f"):-s139_(X,"t*") .
s140_(X,"t*"):-s139_(X,"f") .
s141_(X,"f"):-s140_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*"):-s141_(X,"t*") .

s142_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
d_hasStatus_(X,@new(s142,X,d_hasStatus,1..1),"t"):-choose(s142,X,d_hasStatus,1) .
choose(s142,X,d_hasStatus,1);choose(s142,X,d_hasStatus,0):-s142_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s142_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s143_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s142_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s143_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s142_(X,"t*") .


s144_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s144_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s145_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s144_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s145_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s144_(X,"t*") .


s146_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"t*") .
s147_(X,"f"):-s146_(X,"t*") .
s147_(X,"t*"):-s146_(X,"f") .
d_hasStatus_(X,@new(s147,X,d_hasStatus,1..1),"t"):-choose(s147,X,d_hasStatus,1) .
choose(s147,X,d_hasStatus,1);choose(s147,X,d_hasStatus,0):-s147_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s147_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s148_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s147_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s148_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s147_(X,"t*") .
s149_(X,"f"):-s148_(X,"t*") .
s149_(X,"t*"):-s148_(X,"f") .


s142_(X,"f");s144_(X,"f");s146_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb22_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*"):-s141_(X,"t*") .

s150_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s150_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s151_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s150_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
0 {s151_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s150_(X,"t*") .


s152_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
s153_(X,"f"):-s152_(X,"t*") .
s153_(X,"t*"):-s152_(X,"f") .
d_hasTerm_(X,@new(s153,X,d_hasTerm,1..1),"t"):-choose(s153,X,d_hasTerm,1) .
choose(s153,X,d_hasTerm,1);choose(s153,X,d_hasTerm,0):-s153_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s153_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s154_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s153_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s154_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s153_(X,"t*") .


s155_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"t*") .
s156_(X,"f"):-s155_(X,"t*") .
s156_(X,"t*"):-s155_(X,"f") .
d_hasTerm_(X,@new(s156,X,d_hasTerm,1..1),"t"):-choose(s156,X,d_hasTerm,1) .
choose(s156,X,d_hasTerm,1);choose(s156,X,d_hasTerm,0):-s156_(X,"t*") .
0 {d_hasTerm_(X,Y,"t"):const(Y)} 5:-s156_(X,"t*") .
(C-0) {d_hasTerm_(X,Y,"f"):d_hasTerm_(X,Y,"t*");s157_(Y,"f"):d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f")} (C-0):-s156_(X,"f"),#count {Y:d_hasTerm_(X,Y,"t*")}=C,C>0 .
1 {s157_(Y,"t*"):d_hasTerm_(X,Y,"t**")} 5:-s156_(X,"t*") .
s158_(X,"f"):-s157_(X,"t*") .
s158_(X,"t*"):-s157_(X,"f") .


s150_(X,"f");s152_(X,"f");s155_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb23_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb22_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb23_(X,"f"):-s141_(X,"f") .
s159_(X,"f"):-s140_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*"):-s159_(X,"t*") .

s160_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
d_hasMemo_(X,@new(s160,X,d_hasMemo,1..1),"t"):-choose(s160,X,d_hasMemo,1) .
choose(s160,X,d_hasMemo,1);choose(s160,X,d_hasMemo,0):-s160_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s160_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s161_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s160_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s161_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s160_(X,"t*") .


s162_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s162_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s163_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s162_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s163_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s162_(X,"t*") .


s164_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"t*") .
s165_(X,"f"):-s164_(X,"t*") .
s165_(X,"t*"):-s164_(X,"f") .
d_hasMemo_(X,@new(s165,X,d_hasMemo,1..1),"t"):-choose(s165,X,d_hasMemo,1) .
choose(s165,X,d_hasMemo,1);choose(s165,X,d_hasMemo,0):-s165_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s165_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s166_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s165_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s166_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s165_(X,"t*") .
s167_(X,"f"):-s166_(X,"t*") .
s167_(X,"t*"):-s166_(X,"f") .


s160_(X,"f");s162_(X,"f");s164_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb17_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*"):-s159_(X,"t*") .

s168_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
d_hasMemo_(X,@new(s168,X,d_hasMemo,1..1),"t"):-choose(s168,X,d_hasMemo,1) .
choose(s168,X,d_hasMemo,1);choose(s168,X,d_hasMemo,0):-s168_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s168_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s169_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s168_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s169_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s168_(X,"t*") .


s170_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s170_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s171_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s170_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s171_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s170_(X,"t*") .


s172_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"t*") .
s173_(X,"f"):-s172_(X,"t*") .
s173_(X,"t*"):-s172_(X,"f") .
d_hasMemo_(X,@new(s173,X,d_hasMemo,1..1),"t"):-choose(s173,X,d_hasMemo,1) .
choose(s173,X,d_hasMemo,1);choose(s173,X,d_hasMemo,0):-s173_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s173_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s174_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s173_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s174_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s173_(X,"t*") .
s175_(X,"f"):-s174_(X,"t*") .
s175_(X,"t*"):-s174_(X,"f") .


s168_(X,"f");s170_(X,"f");s172_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb18_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*"):-s159_(X,"t*") .

s176_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
d_hasMemo_(X,@new(s176,X,d_hasMemo,1..1),"t"):-choose(s176,X,d_hasMemo,1) .
choose(s176,X,d_hasMemo,1);choose(s176,X,d_hasMemo,0):-s176_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s176_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s177_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s176_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s177_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s176_(X,"t*") .


s178_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s178_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s179_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s178_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
0 {s179_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s178_(X,"t*") .


s180_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"t*") .
s181_(X,"f"):-s180_(X,"t*") .
s181_(X,"t*"):-s180_(X,"f") .
d_hasMemo_(X,@new(s181,X,d_hasMemo,1..1),"t"):-choose(s181,X,d_hasMemo,1) .
choose(s181,X,d_hasMemo,1);choose(s181,X,d_hasMemo,0):-s181_(X,"t*") .
0 {d_hasMemo_(X,Y,"t"):const(Y)} 5:-s181_(X,"t*") .
(C-0) {d_hasMemo_(X,Y,"f"):d_hasMemo_(X,Y,"t*");s182_(Y,"f"):d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f")} (C-0):-s181_(X,"f"),#count {Y:d_hasMemo_(X,Y,"t*")}=C,C>0 .
1 {s182_(Y,"t*"):d_hasMemo_(X,Y,"t**")} 5:-s181_(X,"t*") .
s183_(X,"f"):-s182_(X,"t*") .
s183_(X,"t*"):-s182_(X,"f") .


s176_(X,"f");s178_(X,"f");s180_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb19_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*"):-s159_(X,"t*") .

s184_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
d_hasStatus_(X,@new(s184,X,d_hasStatus,1..1),"t"):-choose(s184,X,d_hasStatus,1) .
choose(s184,X,d_hasStatus,1);choose(s184,X,d_hasStatus,0):-s184_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s184_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s185_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s184_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s185_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s184_(X,"t*") .


s186_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s186_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s187_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s186_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s187_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s186_(X,"t*") .


s188_(X,"t*"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"t*") .
s189_(X,"f"):-s188_(X,"t*") .
s189_(X,"t*"):-s188_(X,"f") .
d_hasStatus_(X,@new(s189,X,d_hasStatus,1..1),"t"):-choose(s189,X,d_hasStatus,1) .
choose(s189,X,d_hasStatus,1);choose(s189,X,d_hasStatus,0):-s189_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 5:-s189_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s190_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s189_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s190_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 5:-s189_(X,"t*") .
s191_(X,"f"):-s190_(X,"t*") .
s191_(X,"t*"):-s190_(X,"f") .


s184_(X,"f");s186_(X,"f");s188_(X,"f"):-bnode_94f69795baf04bf39e19771496b2bedb16_(X,"f") .
bnode_94f69795baf04bf39e19771496b2bedb17_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb18_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb19_(X,"f");bnode_94f69795baf04bf39e19771496b2bedb16_(X,"f"):-s159_(X,"f") .
s141_(X,"t*");s159_(X,"t*"):-s140_(X,"t*") .
s129_(X,"f");s139_(X,"f"):-s128_(X,"f") .
s0_(X,"t*");s64_(X,"t*");s128_(X,"t*"):-d_ContractComplianceShape_(X,"t*") .

% Interpretation Rules

d_hasStatus_(X,Y,"t**"):-d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f") .
bnode_94f69795baf04bf39e19771496b2bedb22_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_94f69795baf04bf39e19771496b2bedb22_st_(X,Y,"t*"),not bnode_94f69795baf04bf39e19771496b2bedb22_st_(X,Y,"f") .
d_hasTerm_(X,Y,"t**"):-d_hasTerm_(X,Y,"t*"),not d_hasTerm_(X,Y,"f") .
bnode_94f69795baf04bf39e19771496b2bedb23_st_(X,Y,"t**"):-d_hasTerm_(X,Y,"t**"),bnode_94f69795baf04bf39e19771496b2bedb23_st_(X,Y,"t*"),not bnode_94f69795baf04bf39e19771496b2bedb23_st_(X,Y,"f") .
bnode_94f69795baf04bf39e19771496b2bedb26_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_94f69795baf04bf39e19771496b2bedb26_st_(X,Y,"t*"),not bnode_94f69795baf04bf39e19771496b2bedb26_st_(X,Y,"f") .
d_hasMemo_(X,Y,"t**"):-d_hasMemo_(X,Y,"t*"),not d_hasMemo_(X,Y,"f") .
bnode_94f69795baf04bf39e19771496b2bedb17_st_(X,Y,"t**"):-d_hasMemo_(X,Y,"t**"),bnode_94f69795baf04bf39e19771496b2bedb17_st_(X,Y,"t*"),not bnode_94f69795baf04bf39e19771496b2bedb17_st_(X,Y,"f") .
bnode_94f69795baf04bf39e19771496b2bedb18_st_(X,Y,"t**"):-d_hasMemo_(X,Y,"t**"),bnode_94f69795baf04bf39e19771496b2bedb18_st_(X,Y,"t*"),not bnode_94f69795baf04bf39e19771496b2bedb18_st_(X,Y,"f") .
bnode_94f69795baf04bf39e19771496b2bedb19_st_(X,Y,"t**"):-d_hasMemo_(X,Y,"t**"),bnode_94f69795baf04bf39e19771496b2bedb19_st_(X,Y,"t*"),not bnode_94f69795baf04bf39e19771496b2bedb19_st_(X,Y,"f") .
bnode_94f69795baf04bf39e19771496b2bedb16_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_94f69795baf04bf39e19771496b2bedb16_st_(X,Y,"t*"),not bnode_94f69795baf04bf39e19771496b2bedb16_st_(X,Y,"f") .

% Program Constraints

:-d_hasStatus_(X,Y,"t"),d_hasStatus_(X,Y,"f") .
:-s3_(X,"t*"),X!="d_Terminated" .
:-s3_(X,"f"),X="d_Terminated" .
:-s5_(X,"f") .
:-s9_(X,"f") .
:-d_hasTerm_(X,Y,"t"),d_hasTerm_(X,Y,"f") .
:-s12_(X,"f") .
:-s14_(X,"f") .
:-s18_(X,"f") .
:-s24_(X,"f") .
:-s26_(X,"f") .
:-s30_(X,"f") .
:-d_hasMemo_(X,Y,"t"),d_hasMemo_(X,Y,"f") .
:-s33_(X,"t*"),X!="d_MemoA" .
:-s33_(X,"f"),X="d_MemoA" .
:-s35_(X,"f") .
:-s39_(X,"f") .
:-s41_(X,"t*"),X!="d_MemoB" .
:-s41_(X,"f"),X="d_MemoB" .
:-s43_(X,"f") .
:-s47_(X,"f") .
:-s49_(X,"t*"),X!="d_MemoC" .
:-s49_(X,"f"),X="d_MemoC" .
:-s51_(X,"f") .
:-s55_(X,"f") .
:-s57_(X,"t*"),X!="d_Active" .
:-s57_(X,"f"),X="d_Active" .
:-s59_(X,"f") .
:-s63_(X,"f") .
:-s70_(X,"f") .
:-s72_(X,"f") .
:-s76_(X,"f") .
:-s79_(X,"t*"),X!="d_Terminated" .
:-s79_(X,"f"),X="d_Terminated" .
:-s81_(X,"f") .
:-s85_(X,"f") .
:-s87_(X,"f") .
:-s90_(X,"f") .
:-s94_(X,"f") .
:-s97_(X,"t*"),X!="d_MemoA" .
:-s97_(X,"f"),X="d_MemoA" .
:-s99_(X,"f") .
:-s103_(X,"f") .
:-s105_(X,"t*"),X!="d_MemoB" .
:-s105_(X,"f"),X="d_MemoB" .
:-s107_(X,"f") .
:-s111_(X,"f") .
:-s113_(X,"t*"),X!="d_MemoC" .
:-s113_(X,"f"),X="d_MemoC" .
:-s115_(X,"f") .
:-s119_(X,"f") .
:-s121_(X,"t*"),X!="d_Active" .
:-s121_(X,"f"),X="d_Active" .
:-s123_(X,"f") .
:-s127_(X,"f") .
:-s132_(X,"f") .
:-s134_(X,"f") .
:-s138_(X,"f") .
:-s143_(X,"t*"),X!="d_Terminated" .
:-s143_(X,"f"),X="d_Terminated" .
:-s145_(X,"f") .
:-s149_(X,"f") .
:-s151_(X,"f") .
:-s154_(X,"f") .
:-s158_(X,"f") .
:-s161_(X,"t*"),X!="d_MemoA" .
:-s161_(X,"f"),X="d_MemoA" .
:-s163_(X,"f") .
:-s167_(X,"f") .
:-s169_(X,"t*"),X!="d_MemoB" .
:-s169_(X,"f"),X="d_MemoB" .
:-s171_(X,"f") .
:-s175_(X,"f") .
:-s177_(X,"t*"),X!="d_MemoC" .
:-s177_(X,"f"),X="d_MemoC" .
:-s179_(X,"f") .
:-s183_(X,"f") .
:-s185_(X,"t*"),X!="d_Active" .
:-s185_(X,"f"),X="d_Active" .
:-s187_(X,"f") .
:-s191_(X,"f") .

% Change Set Rules

add(d_hasStatus(X,Y)):-d_hasStatus_(X,Y,"t**"),not d_hasStatus(X,Y) .
del(d_hasStatus(X,Y)):-d_hasStatus_(X,Y,"f"),d_hasStatus(X,Y) .
#minimize { 1@1,X,Y: d_hasStatus_(X,Y,"t"), const(Y) } .
add(d_hasTerm(X,Y)):-d_hasTerm_(X,Y,"t**"),not d_hasTerm(X,Y) .
del(d_hasTerm(X,Y)):-d_hasTerm_(X,Y,"f"),d_hasTerm(X,Y) .
#minimize { 1@1,X,Y: d_hasTerm_(X,Y,"t"), const(Y) } .
add(d_hasMemo(X,Y)):-d_hasMemo_(X,Y,"t**"),not d_hasMemo(X,Y) .
del(d_hasMemo(X,Y)):-d_hasMemo_(X,Y,"f"),d_hasMemo(X,Y) .
#minimize { 1@1,X,Y: d_hasMemo_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 1@2,A: add(A); 100@2,D: del(D) } .
#minimize { 1@4,X,S: skipTarget(X,S) } .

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
