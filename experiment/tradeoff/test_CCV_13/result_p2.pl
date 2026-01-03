
% Graph Data

d_Project("d_MyProject") .
d_dependsOn("d_MyProject","d_Lib_Legacy") .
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

targetNode("d_MyProject",d_ProjectShape) .

% Constants

const("d_Lib_PatchC") .
const("d_Lib_v2") .
const("d_Lib_PatchA") .
const("d_Lib_PatchB") .
const("d_Lib_Legacy") .

% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_ProjectShape_("d_MyProject","t*"):-actualTarget("d_MyProject",d_ProjectShape) .

% Annotation Rules

d_dependsOn_(X,Y,"t*"):-d_dependsOn(X,Y) .
d_dependsOn_(X,Y,"t*"):-d_dependsOn_(X,Y,"t") .
bnode_62360533e41941c9865952ca74fa623824_st_(X,Y,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_62360533e41941c9865952ca74fa623825_st_(X,Y,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_62360533e41941c9865952ca74fa623826_st_(X,Y,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_62360533e41941c9865952ca74fa623827_st_(X,Y,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_62360533e41941c9865952ca74fa623828_st_(X,Y,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_62360533e41941c9865952ca74fa623822_st_(X,Y,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_62360533e41941c9865952ca74fa623823_st_(X,Y,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,_),d_dependsOn_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-d_ProjectShape_(X,"f") .
s1_(X,"t*"):-s0_(X,"t*") .
bnode_62360533e41941c9865952ca74fa623824_(X,"t*"):-s1_(X,"t*") .

s2_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
d_dependsOn_(X,@new(s2,X,d_dependsOn,1..1),"t"):-choose(s2,X,d_dependsOn,1) .
choose(s2,X,d_dependsOn,1);choose(s2,X,d_dependsOn,0):-s2_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s2_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s3_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s2_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
d_dependsOn_(X,Y,"f"):-d_dependsOn_(X,Y,"t*"),d_dependsOn_(X,Y,"f") .
1 {s3_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s2_(X,"t*") .


% sh:minCount 0 for bnode_62360533e41941c9865952ca74fa623824
s4_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s4_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s5_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s5_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s4_(X,"t*") .


% universal for bnode_62360533e41941c9865952ca74fa623824
s6_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
s7_(X,"f"):-s6_(X,"t*") .
s7_(X,"t*"):-s6_(X,"f") .
d_dependsOn_(X,@new(s7,X,d_dependsOn,1..1),"t"):-choose(s7,X,d_dependsOn,1) .
choose(s7,X,d_dependsOn,1);choose(s7,X,d_dependsOn,0):-s7_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s7_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s8_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s7_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s8_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s7_(X,"t*") .
s9_(X,"f"):-s8_(X,"t*") .
s9_(X,"t*"):-s8_(X,"f") .


s2_(X,"f");s4_(X,"f");s6_(X,"f"):-bnode_62360533e41941c9865952ca74fa623824_(X,"f") .
bnode_62360533e41941c9865952ca74fa623825_(X,"t*"):-s1_(X,"t*") .

s10_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
d_dependsOn_(X,@new(s10,X,d_dependsOn,1..1),"t"):-choose(s10,X,d_dependsOn,1) .
choose(s10,X,d_dependsOn,1);choose(s10,X,d_dependsOn,0):-s10_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s10_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s11_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s10_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s11_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s10_(X,"t*") .


% sh:minCount 0 for bnode_62360533e41941c9865952ca74fa623825
s12_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s12_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s13_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s12_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s13_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s12_(X,"t*") .


% universal for bnode_62360533e41941c9865952ca74fa623825
s14_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
s15_(X,"f"):-s14_(X,"t*") .
s15_(X,"t*"):-s14_(X,"f") .
d_dependsOn_(X,@new(s15,X,d_dependsOn,1..1),"t"):-choose(s15,X,d_dependsOn,1) .
choose(s15,X,d_dependsOn,1);choose(s15,X,d_dependsOn,0):-s15_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s15_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s16_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s15_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s16_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s15_(X,"t*") .
s17_(X,"f"):-s16_(X,"t*") .
s17_(X,"t*"):-s16_(X,"f") .


s10_(X,"f");s12_(X,"f");s14_(X,"f"):-bnode_62360533e41941c9865952ca74fa623825_(X,"f") .
bnode_62360533e41941c9865952ca74fa623826_(X,"t*"):-s1_(X,"t*") .

s18_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
d_dependsOn_(X,@new(s18,X,d_dependsOn,1..1),"t"):-choose(s18,X,d_dependsOn,1) .
choose(s18,X,d_dependsOn,1);choose(s18,X,d_dependsOn,0):-s18_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s18_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s19_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s18_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s19_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s18_(X,"t*") .


% sh:minCount 0 for bnode_62360533e41941c9865952ca74fa623826
s20_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s20_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s21_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s20_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s21_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s20_(X,"t*") .


% universal for bnode_62360533e41941c9865952ca74fa623826
s22_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
s23_(X,"f"):-s22_(X,"t*") .
s23_(X,"t*"):-s22_(X,"f") .
d_dependsOn_(X,@new(s23,X,d_dependsOn,1..1),"t"):-choose(s23,X,d_dependsOn,1) .
choose(s23,X,d_dependsOn,1);choose(s23,X,d_dependsOn,0):-s23_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s23_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s24_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s23_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s24_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s23_(X,"t*") .
s25_(X,"f"):-s24_(X,"t*") .
s25_(X,"t*"):-s24_(X,"f") .


s18_(X,"f");s20_(X,"f");s22_(X,"f"):-bnode_62360533e41941c9865952ca74fa623826_(X,"f") .
bnode_62360533e41941c9865952ca74fa623827_(X,"t*"):-s1_(X,"t*") .

s26_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
d_dependsOn_(X,@new(s26,X,d_dependsOn,1..1),"t"):-choose(s26,X,d_dependsOn,1) .
choose(s26,X,d_dependsOn,1);choose(s26,X,d_dependsOn,0):-s26_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s26_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s27_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s26_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s27_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s26_(X,"t*") .


% sh:minCount 0 for bnode_62360533e41941c9865952ca74fa623827
s28_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s28_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s29_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s28_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s29_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s28_(X,"t*") .


% universal for bnode_62360533e41941c9865952ca74fa623827
s30_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
s31_(X,"f"):-s30_(X,"t*") .
s31_(X,"t*"):-s30_(X,"f") .
d_dependsOn_(X,@new(s31,X,d_dependsOn,1..1),"t"):-choose(s31,X,d_dependsOn,1) .
choose(s31,X,d_dependsOn,1);choose(s31,X,d_dependsOn,0):-s31_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s31_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s32_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s31_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s32_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s31_(X,"t*") .
s33_(X,"f"):-s32_(X,"t*") .
s33_(X,"t*"):-s32_(X,"f") .


s26_(X,"f");s28_(X,"f");s30_(X,"f"):-bnode_62360533e41941c9865952ca74fa623827_(X,"f") .
bnode_62360533e41941c9865952ca74fa623824_(X,"f");bnode_62360533e41941c9865952ca74fa623825_(X,"f");bnode_62360533e41941c9865952ca74fa623826_(X,"f");bnode_62360533e41941c9865952ca74fa623827_(X,"f"):-s1_(X,"f") .
s34_(X,"t*"):-s0_(X,"t*") .
s35_(X,"f"):-s34_(X,"t*") .
s35_(X,"t*"):-s34_(X,"f") .
s36_(X,"f"):-s35_(X,"f") .
bnode_62360533e41941c9865952ca74fa623828_(X,"t*"):-s36_(X,"t*") .
bnode_62360533e41941c9865952ca74fa623828_(X,"f"):-s36_(X,"f") .

% sh:minCount 0 for bnode_62360533e41941c9865952ca74fa623828
s37_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s37_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s38_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s37_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s38_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s37_(X,"t*") .


% sh:maxCount 0 for bnode_62360533e41941c9865952ca74fa623828
s39_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
s40_(X,"f"):-s39_(X,"t*") .
s40_(X,"t*"):-s39_(X,"f") .
d_dependsOn_(X,@new(s40,X,d_dependsOn,1..1),"t"):-choose(s40,X,d_dependsOn,1) .
choose(s40,X,d_dependsOn,1);choose(s40,X,d_dependsOn,0):-s40_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s40_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s41_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s40_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s41_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s40_(X,"t*") .


% universal for bnode_62360533e41941c9865952ca74fa623828
s42_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
s43_(X,"f"):-s42_(X,"t*") .
s43_(X,"t*"):-s42_(X,"f") .
d_dependsOn_(X,@new(s43,X,d_dependsOn,1..1),"t"):-choose(s43,X,d_dependsOn,1) .
choose(s43,X,d_dependsOn,1);choose(s43,X,d_dependsOn,0):-s43_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s43_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s44_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s43_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s44_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s43_(X,"t*") .
s45_(X,"f"):-s44_(X,"t*") .
s45_(X,"t*"):-s44_(X,"f") .


s37_(X,"f");s39_(X,"f");s42_(X,"f"):-bnode_62360533e41941c9865952ca74fa623828_(X,"f") .
s46_(X,"f"):-s35_(X,"f") .
bnode_62360533e41941c9865952ca74fa623822_(X,"t*"):-s46_(X,"t*") .

s47_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
d_dependsOn_(X,@new(s47,X,d_dependsOn,1..1),"t"):-choose(s47,X,d_dependsOn,1) .
choose(s47,X,d_dependsOn,1);choose(s47,X,d_dependsOn,0):-s47_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s47_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s48_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s47_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s48_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s47_(X,"t*") .


% sh:minCount 0 for bnode_62360533e41941c9865952ca74fa623822
s49_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s49_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s50_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s49_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s50_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s49_(X,"t*") .


% universal for bnode_62360533e41941c9865952ca74fa623822
s51_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
s52_(X,"f"):-s51_(X,"t*") .
s52_(X,"t*"):-s51_(X,"f") .
d_dependsOn_(X,@new(s52,X,d_dependsOn,1..1),"t"):-choose(s52,X,d_dependsOn,1) .
choose(s52,X,d_dependsOn,1);choose(s52,X,d_dependsOn,0):-s52_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s52_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s53_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s52_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s53_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s52_(X,"t*") .
s54_(X,"f"):-s53_(X,"t*") .
s54_(X,"t*"):-s53_(X,"f") .


s47_(X,"f");s49_(X,"f");s51_(X,"f"):-bnode_62360533e41941c9865952ca74fa623822_(X,"f") .
bnode_62360533e41941c9865952ca74fa623823_(X,"t*"):-s46_(X,"t*") .

% sh:minCount 0 for bnode_62360533e41941c9865952ca74fa623823
s55_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s55_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s56_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s55_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s56_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s55_(X,"t*") .


% sh:maxCount 1 for bnode_62360533e41941c9865952ca74fa623823
s57_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
s58_(X,"f"):-s57_(X,"t*") .
s58_(X,"t*"):-s57_(X,"f") .
d_dependsOn_(X,@new(s58,X,d_dependsOn,1..1),"t"):-choose(s58,X,d_dependsOn,1) .
d_dependsOn_(X,@new(s58,X,d_dependsOn,1..2),"t"):-choose(s58,X,d_dependsOn,2) .
choose(s58,X,d_dependsOn,2);choose(s58,X,d_dependsOn,1);choose(s58,X,d_dependsOn,0):-s58_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s58_(X,"t*") .
(C-1) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s59_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-1):-s58_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>1 .
2 {s59_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s58_(X,"t*") .


% universal for bnode_62360533e41941c9865952ca74fa623823
s60_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
s61_(X,"f"):-s60_(X,"t*") .
s61_(X,"t*"):-s60_(X,"f") .
d_dependsOn_(X,@new(s61,X,d_dependsOn,1..1),"t"):-choose(s61,X,d_dependsOn,1) .
choose(s61,X,d_dependsOn,1);choose(s61,X,d_dependsOn,0):-s61_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s61_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s62_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s61_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s62_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s61_(X,"t*") .
s63_(X,"f"):-s62_(X,"t*") .
s63_(X,"t*"):-s62_(X,"f") .


s55_(X,"f");s57_(X,"f");s60_(X,"f"):-bnode_62360533e41941c9865952ca74fa623823_(X,"f") .
bnode_62360533e41941c9865952ca74fa623822_(X,"f");bnode_62360533e41941c9865952ca74fa623823_(X,"f"):-s46_(X,"f") .
s36_(X,"t*");s46_(X,"t*"):-s35_(X,"t*") .
s1_(X,"f");s34_(X,"f"):-s0_(X,"f") .
s64_(X,"f"):-d_ProjectShape_(X,"f") .
s65_(X,"t*"):-s64_(X,"t*") .
bnode_62360533e41941c9865952ca74fa623822_(X,"t*"):-s65_(X,"t*") .

s66_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
d_dependsOn_(X,@new(s66,X,d_dependsOn,1..1),"t"):-choose(s66,X,d_dependsOn,1) .
choose(s66,X,d_dependsOn,1);choose(s66,X,d_dependsOn,0):-s66_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s66_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s67_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s66_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s67_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s66_(X,"t*") .


s68_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s68_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s69_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s68_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s69_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s68_(X,"t*") .


s70_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
s71_(X,"f"):-s70_(X,"t*") .
s71_(X,"t*"):-s70_(X,"f") .
d_dependsOn_(X,@new(s71,X,d_dependsOn,1..1),"t"):-choose(s71,X,d_dependsOn,1) .
choose(s71,X,d_dependsOn,1);choose(s71,X,d_dependsOn,0):-s71_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s71_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s72_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s71_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s72_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s71_(X,"t*") .
s73_(X,"f"):-s72_(X,"t*") .
s73_(X,"t*"):-s72_(X,"f") .


s66_(X,"f");s68_(X,"f");s70_(X,"f"):-bnode_62360533e41941c9865952ca74fa623822_(X,"f") .
bnode_62360533e41941c9865952ca74fa623823_(X,"t*"):-s65_(X,"t*") .

s74_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
s75_(X,"f"):-s74_(X,"t*") .
s75_(X,"t*"):-s74_(X,"f") .
d_dependsOn_(X,@new(s75,X,d_dependsOn,1..1),"t"):-choose(s75,X,d_dependsOn,1) .
d_dependsOn_(X,@new(s75,X,d_dependsOn,1..2),"t"):-choose(s75,X,d_dependsOn,2) .
choose(s75,X,d_dependsOn,2);choose(s75,X,d_dependsOn,1);choose(s75,X,d_dependsOn,0):-s75_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s75_(X,"t*") .
(C-1) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s76_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-1):-s75_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>1 .
2 {s76_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s75_(X,"t*") .


s77_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s77_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s78_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s77_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s78_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s77_(X,"t*") .


s79_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
s80_(X,"f"):-s79_(X,"t*") .
s80_(X,"t*"):-s79_(X,"f") .
d_dependsOn_(X,@new(s80,X,d_dependsOn,1..1),"t"):-choose(s80,X,d_dependsOn,1) .
choose(s80,X,d_dependsOn,1);choose(s80,X,d_dependsOn,0):-s80_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s80_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s81_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s80_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s81_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s80_(X,"t*") .
s82_(X,"f"):-s81_(X,"t*") .
s82_(X,"t*"):-s81_(X,"f") .


s74_(X,"f");s77_(X,"f");s79_(X,"f"):-bnode_62360533e41941c9865952ca74fa623823_(X,"f") .
bnode_62360533e41941c9865952ca74fa623822_(X,"f");bnode_62360533e41941c9865952ca74fa623823_(X,"f"):-s65_(X,"f") .
s83_(X,"t*"):-s64_(X,"t*") .
s84_(X,"f"):-s83_(X,"t*") .
s84_(X,"t*"):-s83_(X,"f") .
s85_(X,"f"):-s84_(X,"f") .
bnode_62360533e41941c9865952ca74fa623824_(X,"t*"):-s85_(X,"t*") .

s86_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
d_dependsOn_(X,@new(s86,X,d_dependsOn,1..1),"t"):-choose(s86,X,d_dependsOn,1) .
choose(s86,X,d_dependsOn,1);choose(s86,X,d_dependsOn,0):-s86_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s86_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s87_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s86_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s87_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s86_(X,"t*") .


s88_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s88_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s89_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s88_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s89_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s88_(X,"t*") .


s90_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
s91_(X,"f"):-s90_(X,"t*") .
s91_(X,"t*"):-s90_(X,"f") .
d_dependsOn_(X,@new(s91,X,d_dependsOn,1..1),"t"):-choose(s91,X,d_dependsOn,1) .
choose(s91,X,d_dependsOn,1);choose(s91,X,d_dependsOn,0):-s91_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s91_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s92_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s91_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s92_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s91_(X,"t*") .
s93_(X,"f"):-s92_(X,"t*") .
s93_(X,"t*"):-s92_(X,"f") .


s86_(X,"f");s88_(X,"f");s90_(X,"f"):-bnode_62360533e41941c9865952ca74fa623824_(X,"f") .
bnode_62360533e41941c9865952ca74fa623825_(X,"t*"):-s85_(X,"t*") .

s94_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
d_dependsOn_(X,@new(s94,X,d_dependsOn,1..1),"t"):-choose(s94,X,d_dependsOn,1) .
choose(s94,X,d_dependsOn,1);choose(s94,X,d_dependsOn,0):-s94_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s94_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s95_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s94_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s95_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s94_(X,"t*") .


s96_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s96_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s97_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s96_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s97_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s96_(X,"t*") .


s98_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
s99_(X,"f"):-s98_(X,"t*") .
s99_(X,"t*"):-s98_(X,"f") .
d_dependsOn_(X,@new(s99,X,d_dependsOn,1..1),"t"):-choose(s99,X,d_dependsOn,1) .
choose(s99,X,d_dependsOn,1);choose(s99,X,d_dependsOn,0):-s99_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s99_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s100_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s99_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s100_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s99_(X,"t*") .
s101_(X,"f"):-s100_(X,"t*") .
s101_(X,"t*"):-s100_(X,"f") .


s94_(X,"f");s96_(X,"f");s98_(X,"f"):-bnode_62360533e41941c9865952ca74fa623825_(X,"f") .
bnode_62360533e41941c9865952ca74fa623826_(X,"t*"):-s85_(X,"t*") .

s102_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
d_dependsOn_(X,@new(s102,X,d_dependsOn,1..1),"t"):-choose(s102,X,d_dependsOn,1) .
choose(s102,X,d_dependsOn,1);choose(s102,X,d_dependsOn,0):-s102_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s102_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s103_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s102_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s103_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s102_(X,"t*") .


s104_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s104_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s105_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s104_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s105_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s104_(X,"t*") .


s106_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
s107_(X,"f"):-s106_(X,"t*") .
s107_(X,"t*"):-s106_(X,"f") .
d_dependsOn_(X,@new(s107,X,d_dependsOn,1..1),"t"):-choose(s107,X,d_dependsOn,1) .
choose(s107,X,d_dependsOn,1);choose(s107,X,d_dependsOn,0):-s107_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s107_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s108_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s107_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s108_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s107_(X,"t*") .
s109_(X,"f"):-s108_(X,"t*") .
s109_(X,"t*"):-s108_(X,"f") .


s102_(X,"f");s104_(X,"f");s106_(X,"f"):-bnode_62360533e41941c9865952ca74fa623826_(X,"f") .
bnode_62360533e41941c9865952ca74fa623827_(X,"t*"):-s85_(X,"t*") .

s110_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
d_dependsOn_(X,@new(s110,X,d_dependsOn,1..1),"t"):-choose(s110,X,d_dependsOn,1) .
choose(s110,X,d_dependsOn,1);choose(s110,X,d_dependsOn,0):-s110_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s110_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s111_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s110_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s111_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s110_(X,"t*") .


s112_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s112_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s113_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s112_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s113_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s112_(X,"t*") .


s114_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
s115_(X,"f"):-s114_(X,"t*") .
s115_(X,"t*"):-s114_(X,"f") .
d_dependsOn_(X,@new(s115,X,d_dependsOn,1..1),"t"):-choose(s115,X,d_dependsOn,1) .
choose(s115,X,d_dependsOn,1);choose(s115,X,d_dependsOn,0):-s115_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s115_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s116_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s115_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s116_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s115_(X,"t*") .
s117_(X,"f"):-s116_(X,"t*") .
s117_(X,"t*"):-s116_(X,"f") .


s110_(X,"f");s112_(X,"f");s114_(X,"f"):-bnode_62360533e41941c9865952ca74fa623827_(X,"f") .
bnode_62360533e41941c9865952ca74fa623824_(X,"f");bnode_62360533e41941c9865952ca74fa623825_(X,"f");bnode_62360533e41941c9865952ca74fa623826_(X,"f");bnode_62360533e41941c9865952ca74fa623827_(X,"f"):-s85_(X,"f") .
s118_(X,"f"):-s84_(X,"f") .
bnode_62360533e41941c9865952ca74fa623828_(X,"t*"):-s118_(X,"t*") .
bnode_62360533e41941c9865952ca74fa623828_(X,"f"):-s118_(X,"f") .

s119_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
s120_(X,"f"):-s119_(X,"t*") .
s120_(X,"t*"):-s119_(X,"f") .
d_dependsOn_(X,@new(s120,X,d_dependsOn,1..1),"t"):-choose(s120,X,d_dependsOn,1) .
choose(s120,X,d_dependsOn,1);choose(s120,X,d_dependsOn,0):-s120_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s120_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s121_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s120_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s121_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s120_(X,"t*") .


s122_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s122_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s123_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s122_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s123_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s122_(X,"t*") .


s124_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
s125_(X,"f"):-s124_(X,"t*") .
s125_(X,"t*"):-s124_(X,"f") .
d_dependsOn_(X,@new(s125,X,d_dependsOn,1..1),"t"):-choose(s125,X,d_dependsOn,1) .
choose(s125,X,d_dependsOn,1);choose(s125,X,d_dependsOn,0):-s125_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s125_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s126_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s125_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s126_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s125_(X,"t*") .
s127_(X,"f"):-s126_(X,"t*") .
s127_(X,"t*"):-s126_(X,"f") .


s119_(X,"f");s122_(X,"f");s124_(X,"f"):-bnode_62360533e41941c9865952ca74fa623828_(X,"f") .
s85_(X,"t*");s118_(X,"t*"):-s84_(X,"t*") .
s65_(X,"f");s83_(X,"f"):-s64_(X,"f") .
s128_(X,"f"):-d_ProjectShape_(X,"f") .
s129_(X,"t*"):-s128_(X,"t*") .
bnode_62360533e41941c9865952ca74fa623828_(X,"t*"):-s129_(X,"t*") .
bnode_62360533e41941c9865952ca74fa623828_(X,"f"):-s129_(X,"f") .

s130_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
s131_(X,"f"):-s130_(X,"t*") .
s131_(X,"t*"):-s130_(X,"f") .
d_dependsOn_(X,@new(s131,X,d_dependsOn,1..1),"t"):-choose(s131,X,d_dependsOn,1) .
choose(s131,X,d_dependsOn,1);choose(s131,X,d_dependsOn,0):-s131_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s131_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s132_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s131_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s132_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s131_(X,"t*") .


s133_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s133_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s134_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s133_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s134_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s133_(X,"t*") .


s135_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623828_(X,"t*") .
s136_(X,"f"):-s135_(X,"t*") .
s136_(X,"t*"):-s135_(X,"f") .
d_dependsOn_(X,@new(s136,X,d_dependsOn,1..1),"t"):-choose(s136,X,d_dependsOn,1) .
choose(s136,X,d_dependsOn,1);choose(s136,X,d_dependsOn,0):-s136_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s136_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s137_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s136_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s137_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s136_(X,"t*") .
s138_(X,"f"):-s137_(X,"t*") .
s138_(X,"t*"):-s137_(X,"f") .


s130_(X,"f");s133_(X,"f");s135_(X,"f"):-bnode_62360533e41941c9865952ca74fa623828_(X,"f") .
s139_(X,"t*"):-s128_(X,"t*") .
s140_(X,"f"):-s139_(X,"t*") .
s140_(X,"t*"):-s139_(X,"f") .
s141_(X,"f"):-s140_(X,"f") .
bnode_62360533e41941c9865952ca74fa623824_(X,"t*"):-s141_(X,"t*") .

s142_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
d_dependsOn_(X,@new(s142,X,d_dependsOn,1..1),"t"):-choose(s142,X,d_dependsOn,1) .
choose(s142,X,d_dependsOn,1);choose(s142,X,d_dependsOn,0):-s142_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s142_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s143_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s142_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s143_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s142_(X,"t*") .


s144_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s144_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s145_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s144_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s145_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s144_(X,"t*") .


s146_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623824_(X,"t*") .
s147_(X,"f"):-s146_(X,"t*") .
s147_(X,"t*"):-s146_(X,"f") .
d_dependsOn_(X,@new(s147,X,d_dependsOn,1..1),"t"):-choose(s147,X,d_dependsOn,1) .
choose(s147,X,d_dependsOn,1);choose(s147,X,d_dependsOn,0):-s147_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s147_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s148_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s147_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s148_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s147_(X,"t*") .
s149_(X,"f"):-s148_(X,"t*") .
s149_(X,"t*"):-s148_(X,"f") .


s142_(X,"f");s144_(X,"f");s146_(X,"f"):-bnode_62360533e41941c9865952ca74fa623824_(X,"f") .
bnode_62360533e41941c9865952ca74fa623825_(X,"t*"):-s141_(X,"t*") .

s150_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
d_dependsOn_(X,@new(s150,X,d_dependsOn,1..1),"t"):-choose(s150,X,d_dependsOn,1) .
choose(s150,X,d_dependsOn,1);choose(s150,X,d_dependsOn,0):-s150_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s150_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s151_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s150_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s151_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s150_(X,"t*") .


s152_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s152_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s153_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s152_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s153_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s152_(X,"t*") .


s154_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623825_(X,"t*") .
s155_(X,"f"):-s154_(X,"t*") .
s155_(X,"t*"):-s154_(X,"f") .
d_dependsOn_(X,@new(s155,X,d_dependsOn,1..1),"t"):-choose(s155,X,d_dependsOn,1) .
choose(s155,X,d_dependsOn,1);choose(s155,X,d_dependsOn,0):-s155_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s155_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s156_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s155_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s156_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s155_(X,"t*") .
s157_(X,"f"):-s156_(X,"t*") .
s157_(X,"t*"):-s156_(X,"f") .


s150_(X,"f");s152_(X,"f");s154_(X,"f"):-bnode_62360533e41941c9865952ca74fa623825_(X,"f") .
bnode_62360533e41941c9865952ca74fa623826_(X,"t*"):-s141_(X,"t*") .

s158_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
d_dependsOn_(X,@new(s158,X,d_dependsOn,1..1),"t"):-choose(s158,X,d_dependsOn,1) .
choose(s158,X,d_dependsOn,1);choose(s158,X,d_dependsOn,0):-s158_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s158_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s159_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s158_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s159_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s158_(X,"t*") .


s160_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s160_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s161_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s160_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s161_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s160_(X,"t*") .


s162_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623826_(X,"t*") .
s163_(X,"f"):-s162_(X,"t*") .
s163_(X,"t*"):-s162_(X,"f") .
d_dependsOn_(X,@new(s163,X,d_dependsOn,1..1),"t"):-choose(s163,X,d_dependsOn,1) .
choose(s163,X,d_dependsOn,1);choose(s163,X,d_dependsOn,0):-s163_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s163_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s164_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s163_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s164_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s163_(X,"t*") .
s165_(X,"f"):-s164_(X,"t*") .
s165_(X,"t*"):-s164_(X,"f") .


s158_(X,"f");s160_(X,"f");s162_(X,"f"):-bnode_62360533e41941c9865952ca74fa623826_(X,"f") .
bnode_62360533e41941c9865952ca74fa623827_(X,"t*"):-s141_(X,"t*") .

s166_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
d_dependsOn_(X,@new(s166,X,d_dependsOn,1..1),"t"):-choose(s166,X,d_dependsOn,1) .
choose(s166,X,d_dependsOn,1);choose(s166,X,d_dependsOn,0):-s166_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s166_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s167_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s166_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s167_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s166_(X,"t*") .


s168_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s168_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s169_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s168_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s169_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s168_(X,"t*") .


s170_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623827_(X,"t*") .
s171_(X,"f"):-s170_(X,"t*") .
s171_(X,"t*"):-s170_(X,"f") .
d_dependsOn_(X,@new(s171,X,d_dependsOn,1..1),"t"):-choose(s171,X,d_dependsOn,1) .
choose(s171,X,d_dependsOn,1);choose(s171,X,d_dependsOn,0):-s171_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s171_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s172_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s171_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s172_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s171_(X,"t*") .
s173_(X,"f"):-s172_(X,"t*") .
s173_(X,"t*"):-s172_(X,"f") .


s166_(X,"f");s168_(X,"f");s170_(X,"f"):-bnode_62360533e41941c9865952ca74fa623827_(X,"f") .
bnode_62360533e41941c9865952ca74fa623824_(X,"f");bnode_62360533e41941c9865952ca74fa623825_(X,"f");bnode_62360533e41941c9865952ca74fa623826_(X,"f");bnode_62360533e41941c9865952ca74fa623827_(X,"f"):-s141_(X,"f") .
s174_(X,"f"):-s140_(X,"f") .
bnode_62360533e41941c9865952ca74fa623822_(X,"t*"):-s174_(X,"t*") .

s175_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
d_dependsOn_(X,@new(s175,X,d_dependsOn,1..1),"t"):-choose(s175,X,d_dependsOn,1) .
choose(s175,X,d_dependsOn,1);choose(s175,X,d_dependsOn,0):-s175_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s175_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s176_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s175_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s176_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s175_(X,"t*") .


s177_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s177_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s178_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s177_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s178_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s177_(X,"t*") .


s179_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623822_(X,"t*") .
s180_(X,"f"):-s179_(X,"t*") .
s180_(X,"t*"):-s179_(X,"f") .
d_dependsOn_(X,@new(s180,X,d_dependsOn,1..1),"t"):-choose(s180,X,d_dependsOn,1) .
choose(s180,X,d_dependsOn,1);choose(s180,X,d_dependsOn,0):-s180_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s180_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s181_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s180_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s181_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s180_(X,"t*") .
s182_(X,"f"):-s181_(X,"t*") .
s182_(X,"t*"):-s181_(X,"f") .


s175_(X,"f");s177_(X,"f");s179_(X,"f"):-bnode_62360533e41941c9865952ca74fa623822_(X,"f") .
bnode_62360533e41941c9865952ca74fa623823_(X,"t*"):-s174_(X,"t*") .

s183_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s183_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s184_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s183_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s184_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s183_(X,"t*") .


s185_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
s186_(X,"f"):-s185_(X,"t*") .
s186_(X,"t*"):-s185_(X,"f") .
d_dependsOn_(X,@new(s186,X,d_dependsOn,1..1),"t"):-choose(s186,X,d_dependsOn,1) .
d_dependsOn_(X,@new(s186,X,d_dependsOn,1..2),"t"):-choose(s186,X,d_dependsOn,2) .
choose(s186,X,d_dependsOn,2);choose(s186,X,d_dependsOn,1);choose(s186,X,d_dependsOn,0):-s186_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s186_(X,"t*") .
(C-1) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s187_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-1):-s186_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>1 .
2 {s187_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s186_(X,"t*") .


s188_(X,"t*"):-bnode_62360533e41941c9865952ca74fa623823_(X,"t*") .
s189_(X,"f"):-s188_(X,"t*") .
s189_(X,"t*"):-s188_(X,"f") .
d_dependsOn_(X,@new(s189,X,d_dependsOn,1..1),"t"):-choose(s189,X,d_dependsOn,1) .
choose(s189,X,d_dependsOn,1);choose(s189,X,d_dependsOn,0):-s189_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s189_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s190_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s189_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s190_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s189_(X,"t*") .
s191_(X,"f"):-s190_(X,"t*") .
s191_(X,"t*"):-s190_(X,"f") .


s183_(X,"f");s185_(X,"f");s188_(X,"f"):-bnode_62360533e41941c9865952ca74fa623823_(X,"f") .
bnode_62360533e41941c9865952ca74fa623822_(X,"f");bnode_62360533e41941c9865952ca74fa623823_(X,"f"):-s174_(X,"f") .
s141_(X,"t*");s174_(X,"t*"):-s140_(X,"t*") .
s129_(X,"f");s139_(X,"f"):-s128_(X,"f") .
s0_(X,"t*");s64_(X,"t*");s128_(X,"t*"):-d_ProjectShape_(X,"t*") .

% Interpretation Rules

d_dependsOn_(X,Y,"t**"):-d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f") .
bnode_62360533e41941c9865952ca74fa623824_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_62360533e41941c9865952ca74fa623824_st_(X,Y,"t*"),not bnode_62360533e41941c9865952ca74fa623824_st_(X,Y,"f") .
bnode_62360533e41941c9865952ca74fa623825_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_62360533e41941c9865952ca74fa623825_st_(X,Y,"t*"),not bnode_62360533e41941c9865952ca74fa623825_st_(X,Y,"f") .
bnode_62360533e41941c9865952ca74fa623826_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_62360533e41941c9865952ca74fa623826_st_(X,Y,"t*"),not bnode_62360533e41941c9865952ca74fa623826_st_(X,Y,"f") .
bnode_62360533e41941c9865952ca74fa623827_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_62360533e41941c9865952ca74fa623827_st_(X,Y,"t*"),not bnode_62360533e41941c9865952ca74fa623827_st_(X,Y,"f") .
bnode_62360533e41941c9865952ca74fa623828_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_62360533e41941c9865952ca74fa623828_st_(X,Y,"t*"),not bnode_62360533e41941c9865952ca74fa623828_st_(X,Y,"f") .
bnode_62360533e41941c9865952ca74fa623822_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_62360533e41941c9865952ca74fa623822_st_(X,Y,"t*"),not bnode_62360533e41941c9865952ca74fa623822_st_(X,Y,"f") .
bnode_62360533e41941c9865952ca74fa623823_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_62360533e41941c9865952ca74fa623823_st_(X,Y,"t*"),not bnode_62360533e41941c9865952ca74fa623823_st_(X,Y,"f") .

% Program Constraints

:-d_dependsOn_(X,Y,"t"),d_dependsOn_(X,Y,"f") .
:-s3_(X,"t*"),X!="d_Lib_Legacy" .
:-s3_(X,"f"),X="d_Lib_Legacy" .
:-s5_(X,"f") .
:-s9_(X,"f") .
:-s11_(X,"t*"),X!="d_Lib_PatchA" .
:-s11_(X,"f"),X="d_Lib_PatchA" .
:-s13_(X,"f") .
:-s17_(X,"f") .
:-s19_(X,"t*"),X!="d_Lib_PatchB" .
:-s19_(X,"f"),X="d_Lib_PatchB" .
:-s21_(X,"f") .
:-s25_(X,"f") .
:-s27_(X,"t*"),X!="d_Lib_PatchC" .
:-s27_(X,"f"),X="d_Lib_PatchC" .
:-s29_(X,"f") .
:-s33_(X,"f") .
:-s38_(X,"f") .
:-s41_(X,"f") .
:-s45_(X,"f") .
:-s48_(X,"t*"),X!="d_Lib_v2" .
:-s48_(X,"f"),X="d_Lib_v2" .
:-s50_(X,"f") .
:-s54_(X,"f") .
:-s56_(X,"f") .
:-s59_(X,"f") .
:-s63_(X,"f") .
:-s67_(X,"t*"),X!="d_Lib_v2" .
:-s67_(X,"f"),X="d_Lib_v2" .
:-s69_(X,"f") .
:-s73_(X,"f") .
:-s76_(X,"f") .
:-s78_(X,"f") .
:-s82_(X,"f") .
:-s87_(X,"t*"),X!="d_Lib_Legacy" .
:-s87_(X,"f"),X="d_Lib_Legacy" .
:-s89_(X,"f") .
:-s93_(X,"f") .
:-s95_(X,"t*"),X!="d_Lib_PatchA" .
:-s95_(X,"f"),X="d_Lib_PatchA" .
:-s97_(X,"f") .
:-s101_(X,"f") .
:-s103_(X,"t*"),X!="d_Lib_PatchB" .
:-s103_(X,"f"),X="d_Lib_PatchB" .
:-s105_(X,"f") .
:-s109_(X,"f") .
:-s111_(X,"t*"),X!="d_Lib_PatchC" .
:-s111_(X,"f"),X="d_Lib_PatchC" .
:-s113_(X,"f") .
:-s117_(X,"f") .
:-s121_(X,"f") .
:-s123_(X,"f") .
:-s127_(X,"f") .
:-s132_(X,"f") .
:-s134_(X,"f") .
:-s138_(X,"f") .
:-s143_(X,"t*"),X!="d_Lib_Legacy" .
:-s143_(X,"f"),X="d_Lib_Legacy" .
:-s145_(X,"f") .
:-s149_(X,"f") .
:-s151_(X,"t*"),X!="d_Lib_PatchA" .
:-s151_(X,"f"),X="d_Lib_PatchA" .
:-s153_(X,"f") .
:-s157_(X,"f") .
:-s159_(X,"t*"),X!="d_Lib_PatchB" .
:-s159_(X,"f"),X="d_Lib_PatchB" .
:-s161_(X,"f") .
:-s165_(X,"f") .
:-s167_(X,"t*"),X!="d_Lib_PatchC" .
:-s167_(X,"f"),X="d_Lib_PatchC" .
:-s169_(X,"f") .
:-s173_(X,"f") .
:-s176_(X,"t*"),X!="d_Lib_v2" .
:-s176_(X,"f"),X="d_Lib_v2" .
:-s178_(X,"f") .
:-s182_(X,"f") .
:-s184_(X,"f") .
:-s187_(X,"f") .
:-s191_(X,"f") .

% Change Set Rules

add(d_dependsOn(X,Y)):-d_dependsOn_(X,Y,"t**"),not d_dependsOn(X,Y) .
del(d_dependsOn(X,Y)):-d_dependsOn_(X,Y,"f"),d_dependsOn(X,Y) .
#minimize { 1@1,X,Y: d_dependsOn_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 1@2,A: add(A); 100@2,D: del(D) } .
#minimize { 1@4,X,S: skipTarget(X,S) } .

% Repair Strategy Rules

#maximize { 1@3,X: add(d_dependsOn(X,"d_Lib_PatchA")) } .
#maximize { 1@3,X: add(d_dependsOn(X,"d_Lib_v2")) } .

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
