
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
bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_st_(X,Y,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_st_(X,Y,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_st_(X,Y,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_st_(X,Y,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_st_(X,Y,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_st_(X,Y,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,_),d_dependsOn_(X,Y,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_st_(X,Y,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,_),d_dependsOn_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-d_ProjectShape_(X,"f") .
s1_(X,"t*"):-s0_(X,"t*") .
s2_(X,"f"):-s1_(X,"t*") .
s2_(X,"t*"):-s1_(X,"f") .
s3_(X,"f"):-s2_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*"):-s3_(X,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"f"):-s3_(X,"f") .

% sh:minCount 0 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8426
s4_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s4_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s5_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
d_dependsOn_(X,Y,"f"):-d_dependsOn_(X,Y,"t*"),d_dependsOn_(X,Y,"f") .
0 {s5_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s4_(X,"t*") .


% sh:maxCount 0 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8426
s6_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
s7_(X,"f"):-s6_(X,"t*") .
s7_(X,"t*"):-s6_(X,"f") .
d_dependsOn_(X,@new(s7,X,d_dependsOn,1..1),"t"):-choose(s7,X,d_dependsOn,1) .
choose(s7,X,d_dependsOn,1);choose(s7,X,d_dependsOn,0):-s7_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s7_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s8_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s7_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s8_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s7_(X,"t*") .


% universal for bnode_2cf0051e653c4815b23c2ea5ffc4ab8426
s9_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
s10_(X,"f"):-s9_(X,"t*") .
s10_(X,"t*"):-s9_(X,"f") .
d_dependsOn_(X,@new(s10,X,d_dependsOn,1..1),"t"):-choose(s10,X,d_dependsOn,1) .
choose(s10,X,d_dependsOn,1);choose(s10,X,d_dependsOn,0):-s10_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s10_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s11_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s10_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s11_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s10_(X,"t*") .
s12_(X,"f"):-s11_(X,"t*") .
s12_(X,"t*"):-s11_(X,"f") .


s4_(X,"f");s6_(X,"f");s9_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"f") .
s13_(X,"f"):-s2_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*"):-s13_(X,"t*") .

s14_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
d_dependsOn_(X,@new(s14,X,d_dependsOn,1..1),"t"):-choose(s14,X,d_dependsOn,1) .
choose(s14,X,d_dependsOn,1);choose(s14,X,d_dependsOn,0):-s14_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s14_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s15_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s14_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s15_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s14_(X,"t*") .


% sh:minCount 0 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8420
s16_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s16_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s17_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s16_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s17_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s16_(X,"t*") .


% universal for bnode_2cf0051e653c4815b23c2ea5ffc4ab8420
s18_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
s19_(X,"f"):-s18_(X,"t*") .
s19_(X,"t*"):-s18_(X,"f") .
d_dependsOn_(X,@new(s19,X,d_dependsOn,1..1),"t"):-choose(s19,X,d_dependsOn,1) .
choose(s19,X,d_dependsOn,1);choose(s19,X,d_dependsOn,0):-s19_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s19_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s20_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s19_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s20_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s19_(X,"t*") .
s21_(X,"f"):-s20_(X,"t*") .
s21_(X,"t*"):-s20_(X,"f") .


s14_(X,"f");s16_(X,"f");s18_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*"):-s13_(X,"t*") .

s22_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
d_dependsOn_(X,@new(s22,X,d_dependsOn,1..1),"t"):-choose(s22,X,d_dependsOn,1) .
choose(s22,X,d_dependsOn,1);choose(s22,X,d_dependsOn,0):-s22_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s22_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s23_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s22_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s23_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s22_(X,"t*") .


% sh:minCount 0 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8421
s24_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s24_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s25_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s24_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s25_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s24_(X,"t*") .


% universal for bnode_2cf0051e653c4815b23c2ea5ffc4ab8421
s26_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
s27_(X,"f"):-s26_(X,"t*") .
s27_(X,"t*"):-s26_(X,"f") .
d_dependsOn_(X,@new(s27,X,d_dependsOn,1..1),"t"):-choose(s27,X,d_dependsOn,1) .
choose(s27,X,d_dependsOn,1);choose(s27,X,d_dependsOn,0):-s27_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s27_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s28_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s27_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s28_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s27_(X,"t*") .
s29_(X,"f"):-s28_(X,"t*") .
s29_(X,"t*"):-s28_(X,"f") .


s22_(X,"f");s24_(X,"f");s26_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*"):-s13_(X,"t*") .

s30_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
d_dependsOn_(X,@new(s30,X,d_dependsOn,1..1),"t"):-choose(s30,X,d_dependsOn,1) .
choose(s30,X,d_dependsOn,1);choose(s30,X,d_dependsOn,0):-s30_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s30_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s31_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s30_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s31_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s30_(X,"t*") .


% sh:minCount 0 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8422
s32_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s32_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s33_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s32_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s33_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s32_(X,"t*") .


% universal for bnode_2cf0051e653c4815b23c2ea5ffc4ab8422
s34_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
s35_(X,"f"):-s34_(X,"t*") .
s35_(X,"t*"):-s34_(X,"f") .
d_dependsOn_(X,@new(s35,X,d_dependsOn,1..1),"t"):-choose(s35,X,d_dependsOn,1) .
choose(s35,X,d_dependsOn,1);choose(s35,X,d_dependsOn,0):-s35_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s35_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s36_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s35_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s36_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s35_(X,"t*") .
s37_(X,"f"):-s36_(X,"t*") .
s37_(X,"t*"):-s36_(X,"f") .


s30_(X,"f");s32_(X,"f");s34_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*"):-s13_(X,"t*") .

s38_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
d_dependsOn_(X,@new(s38,X,d_dependsOn,1..1),"t"):-choose(s38,X,d_dependsOn,1) .
choose(s38,X,d_dependsOn,1);choose(s38,X,d_dependsOn,0):-s38_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s38_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s39_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s38_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s39_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s38_(X,"t*") .


% sh:minCount 0 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8423
s40_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s40_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s41_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s40_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s41_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s40_(X,"t*") .


% universal for bnode_2cf0051e653c4815b23c2ea5ffc4ab8423
s42_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
s43_(X,"f"):-s42_(X,"t*") .
s43_(X,"t*"):-s42_(X,"f") .
d_dependsOn_(X,@new(s43,X,d_dependsOn,1..1),"t"):-choose(s43,X,d_dependsOn,1) .
choose(s43,X,d_dependsOn,1);choose(s43,X,d_dependsOn,0):-s43_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s43_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s44_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s43_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s44_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s43_(X,"t*") .
s45_(X,"f"):-s44_(X,"t*") .
s45_(X,"t*"):-s44_(X,"f") .


s38_(X,"f");s40_(X,"f");s42_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"f"):-s13_(X,"f") .
s3_(X,"t*");s13_(X,"t*"):-s2_(X,"t*") .
s46_(X,"t*"):-s0_(X,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*"):-s46_(X,"t*") .

% sh:minCount 0 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8417
s47_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s47_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s48_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s47_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s48_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s47_(X,"t*") .


% sh:maxCount 1 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8417
s49_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
s50_(X,"f"):-s49_(X,"t*") .
s50_(X,"t*"):-s49_(X,"f") .
d_dependsOn_(X,@new(s50,X,d_dependsOn,1..1),"t"):-choose(s50,X,d_dependsOn,1) .
d_dependsOn_(X,@new(s50,X,d_dependsOn,1..2),"t"):-choose(s50,X,d_dependsOn,2) .
choose(s50,X,d_dependsOn,2);choose(s50,X,d_dependsOn,1);choose(s50,X,d_dependsOn,0):-s50_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s50_(X,"t*") .
(C-1) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s51_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-1):-s50_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>1 .
2 {s51_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s50_(X,"t*") .


% universal for bnode_2cf0051e653c4815b23c2ea5ffc4ab8417
s52_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
s53_(X,"f"):-s52_(X,"t*") .
s53_(X,"t*"):-s52_(X,"f") .
d_dependsOn_(X,@new(s53,X,d_dependsOn,1..1),"t"):-choose(s53,X,d_dependsOn,1) .
choose(s53,X,d_dependsOn,1);choose(s53,X,d_dependsOn,0):-s53_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s53_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s54_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s53_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s54_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s53_(X,"t*") .
s55_(X,"f"):-s54_(X,"t*") .
s55_(X,"t*"):-s54_(X,"f") .


s47_(X,"f");s49_(X,"f");s52_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*"):-s46_(X,"t*") .

s56_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
d_dependsOn_(X,@new(s56,X,d_dependsOn,1..1),"t"):-choose(s56,X,d_dependsOn,1) .
choose(s56,X,d_dependsOn,1);choose(s56,X,d_dependsOn,0):-s56_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s56_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s57_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s56_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s57_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s56_(X,"t*") .


% sh:minCount 0 for bnode_2cf0051e653c4815b23c2ea5ffc4ab8416
s58_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s58_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s59_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s58_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s59_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s58_(X,"t*") .


% universal for bnode_2cf0051e653c4815b23c2ea5ffc4ab8416
s60_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
s61_(X,"f"):-s60_(X,"t*") .
s61_(X,"t*"):-s60_(X,"f") .
d_dependsOn_(X,@new(s61,X,d_dependsOn,1..1),"t"):-choose(s61,X,d_dependsOn,1) .
choose(s61,X,d_dependsOn,1);choose(s61,X,d_dependsOn,0):-s61_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s61_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s62_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s61_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s62_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s61_(X,"t*") .
s63_(X,"f"):-s62_(X,"t*") .
s63_(X,"t*"):-s62_(X,"f") .


s56_(X,"f");s58_(X,"f");s60_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"f"):-s46_(X,"f") .
s1_(X,"f");s46_(X,"f"):-s0_(X,"f") .
s64_(X,"f"):-d_ProjectShape_(X,"f") .
s65_(X,"t*"):-s64_(X,"t*") .
s66_(X,"f"):-s65_(X,"t*") .
s66_(X,"t*"):-s65_(X,"f") .
s67_(X,"f"):-s66_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*"):-s67_(X,"t*") .

s68_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
s69_(X,"f"):-s68_(X,"t*") .
s69_(X,"t*"):-s68_(X,"f") .
d_dependsOn_(X,@new(s69,X,d_dependsOn,1..1),"t"):-choose(s69,X,d_dependsOn,1) .
d_dependsOn_(X,@new(s69,X,d_dependsOn,1..2),"t"):-choose(s69,X,d_dependsOn,2) .
choose(s69,X,d_dependsOn,2);choose(s69,X,d_dependsOn,1);choose(s69,X,d_dependsOn,0):-s69_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s69_(X,"t*") .
(C-1) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s70_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-1):-s69_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>1 .
2 {s70_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s69_(X,"t*") .


s71_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s71_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s72_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s71_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s72_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s71_(X,"t*") .


s73_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
s74_(X,"f"):-s73_(X,"t*") .
s74_(X,"t*"):-s73_(X,"f") .
d_dependsOn_(X,@new(s74,X,d_dependsOn,1..1),"t"):-choose(s74,X,d_dependsOn,1) .
choose(s74,X,d_dependsOn,1);choose(s74,X,d_dependsOn,0):-s74_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s74_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s75_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s74_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s75_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s74_(X,"t*") .
s76_(X,"f"):-s75_(X,"t*") .
s76_(X,"t*"):-s75_(X,"f") .


s68_(X,"f");s71_(X,"f");s73_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*"):-s67_(X,"t*") .

s77_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
d_dependsOn_(X,@new(s77,X,d_dependsOn,1..1),"t"):-choose(s77,X,d_dependsOn,1) .
choose(s77,X,d_dependsOn,1);choose(s77,X,d_dependsOn,0):-s77_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s77_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s78_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s77_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s78_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s77_(X,"t*") .


s79_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s79_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s80_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s79_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s80_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s79_(X,"t*") .


s81_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
s82_(X,"f"):-s81_(X,"t*") .
s82_(X,"t*"):-s81_(X,"f") .
d_dependsOn_(X,@new(s82,X,d_dependsOn,1..1),"t"):-choose(s82,X,d_dependsOn,1) .
choose(s82,X,d_dependsOn,1);choose(s82,X,d_dependsOn,0):-s82_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s82_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s83_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s82_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s83_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s82_(X,"t*") .
s84_(X,"f"):-s83_(X,"t*") .
s84_(X,"t*"):-s83_(X,"f") .


s77_(X,"f");s79_(X,"f");s81_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"f"):-s67_(X,"f") .
s85_(X,"f"):-s66_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*"):-s85_(X,"t*") .

s86_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
d_dependsOn_(X,@new(s86,X,d_dependsOn,1..1),"t"):-choose(s86,X,d_dependsOn,1) .
choose(s86,X,d_dependsOn,1);choose(s86,X,d_dependsOn,0):-s86_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s86_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s87_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s86_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s87_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s86_(X,"t*") .


s88_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s88_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s89_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s88_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s89_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s88_(X,"t*") .


s90_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
s91_(X,"f"):-s90_(X,"t*") .
s91_(X,"t*"):-s90_(X,"f") .
d_dependsOn_(X,@new(s91,X,d_dependsOn,1..1),"t"):-choose(s91,X,d_dependsOn,1) .
choose(s91,X,d_dependsOn,1);choose(s91,X,d_dependsOn,0):-s91_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s91_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s92_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s91_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s92_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s91_(X,"t*") .
s93_(X,"f"):-s92_(X,"t*") .
s93_(X,"t*"):-s92_(X,"f") .


s86_(X,"f");s88_(X,"f");s90_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*"):-s85_(X,"t*") .

s94_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
d_dependsOn_(X,@new(s94,X,d_dependsOn,1..1),"t"):-choose(s94,X,d_dependsOn,1) .
choose(s94,X,d_dependsOn,1);choose(s94,X,d_dependsOn,0):-s94_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s94_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s95_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s94_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s95_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s94_(X,"t*") .


s96_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s96_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s97_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s96_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s97_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s96_(X,"t*") .


s98_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
s99_(X,"f"):-s98_(X,"t*") .
s99_(X,"t*"):-s98_(X,"f") .
d_dependsOn_(X,@new(s99,X,d_dependsOn,1..1),"t"):-choose(s99,X,d_dependsOn,1) .
choose(s99,X,d_dependsOn,1);choose(s99,X,d_dependsOn,0):-s99_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s99_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s100_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s99_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s100_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s99_(X,"t*") .
s101_(X,"f"):-s100_(X,"t*") .
s101_(X,"t*"):-s100_(X,"f") .


s94_(X,"f");s96_(X,"f");s98_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*"):-s85_(X,"t*") .

s102_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
d_dependsOn_(X,@new(s102,X,d_dependsOn,1..1),"t"):-choose(s102,X,d_dependsOn,1) .
choose(s102,X,d_dependsOn,1);choose(s102,X,d_dependsOn,0):-s102_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s102_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s103_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s102_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s103_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s102_(X,"t*") .


s104_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s104_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s105_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s104_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s105_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s104_(X,"t*") .


s106_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
s107_(X,"f"):-s106_(X,"t*") .
s107_(X,"t*"):-s106_(X,"f") .
d_dependsOn_(X,@new(s107,X,d_dependsOn,1..1),"t"):-choose(s107,X,d_dependsOn,1) .
choose(s107,X,d_dependsOn,1);choose(s107,X,d_dependsOn,0):-s107_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s107_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s108_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s107_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s108_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s107_(X,"t*") .
s109_(X,"f"):-s108_(X,"t*") .
s109_(X,"t*"):-s108_(X,"f") .


s102_(X,"f");s104_(X,"f");s106_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*"):-s85_(X,"t*") .

s110_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
d_dependsOn_(X,@new(s110,X,d_dependsOn,1..1),"t"):-choose(s110,X,d_dependsOn,1) .
choose(s110,X,d_dependsOn,1);choose(s110,X,d_dependsOn,0):-s110_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s110_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s111_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s110_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s111_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s110_(X,"t*") .


s112_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s112_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s113_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s112_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s113_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s112_(X,"t*") .


s114_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
s115_(X,"f"):-s114_(X,"t*") .
s115_(X,"t*"):-s114_(X,"f") .
d_dependsOn_(X,@new(s115,X,d_dependsOn,1..1),"t"):-choose(s115,X,d_dependsOn,1) .
choose(s115,X,d_dependsOn,1);choose(s115,X,d_dependsOn,0):-s115_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s115_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s116_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s115_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s116_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s115_(X,"t*") .
s117_(X,"f"):-s116_(X,"t*") .
s117_(X,"t*"):-s116_(X,"f") .


s110_(X,"f");s112_(X,"f");s114_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"f"):-s85_(X,"f") .
s67_(X,"t*");s85_(X,"t*"):-s66_(X,"t*") .
s118_(X,"t*"):-s64_(X,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*"):-s118_(X,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"f"):-s118_(X,"f") .

s119_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
s120_(X,"f"):-s119_(X,"t*") .
s120_(X,"t*"):-s119_(X,"f") .
d_dependsOn_(X,@new(s120,X,d_dependsOn,1..1),"t"):-choose(s120,X,d_dependsOn,1) .
choose(s120,X,d_dependsOn,1);choose(s120,X,d_dependsOn,0):-s120_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s120_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s121_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s120_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s121_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s120_(X,"t*") .


s122_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s122_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s123_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s122_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s123_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s122_(X,"t*") .


s124_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
s125_(X,"f"):-s124_(X,"t*") .
s125_(X,"t*"):-s124_(X,"f") .
d_dependsOn_(X,@new(s125,X,d_dependsOn,1..1),"t"):-choose(s125,X,d_dependsOn,1) .
choose(s125,X,d_dependsOn,1);choose(s125,X,d_dependsOn,0):-s125_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s125_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s126_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s125_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s126_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s125_(X,"t*") .
s127_(X,"f"):-s126_(X,"t*") .
s127_(X,"t*"):-s126_(X,"f") .


s119_(X,"f");s122_(X,"f");s124_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"f") .
s65_(X,"f");s118_(X,"f"):-s64_(X,"f") .
s128_(X,"f"):-d_ProjectShape_(X,"f") .
s129_(X,"t*"):-s128_(X,"t*") .
s130_(X,"f"):-s129_(X,"t*") .
s130_(X,"t*"):-s129_(X,"f") .
s131_(X,"f"):-s130_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*"):-s131_(X,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"f"):-s131_(X,"f") .

s132_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s132_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s133_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s132_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s133_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s132_(X,"t*") .


s134_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
s135_(X,"f"):-s134_(X,"t*") .
s135_(X,"t*"):-s134_(X,"f") .
d_dependsOn_(X,@new(s135,X,d_dependsOn,1..1),"t"):-choose(s135,X,d_dependsOn,1) .
choose(s135,X,d_dependsOn,1);choose(s135,X,d_dependsOn,0):-s135_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s135_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s136_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s135_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s136_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s135_(X,"t*") .


s137_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"t*") .
s138_(X,"f"):-s137_(X,"t*") .
s138_(X,"t*"):-s137_(X,"f") .
d_dependsOn_(X,@new(s138,X,d_dependsOn,1..1),"t"):-choose(s138,X,d_dependsOn,1) .
choose(s138,X,d_dependsOn,1);choose(s138,X,d_dependsOn,0):-s138_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s138_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s139_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s138_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s139_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s138_(X,"t*") .
s140_(X,"f"):-s139_(X,"t*") .
s140_(X,"t*"):-s139_(X,"f") .


s132_(X,"f");s134_(X,"f");s137_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_(X,"f") .
s141_(X,"f"):-s130_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*"):-s141_(X,"t*") .

s142_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
s143_(X,"f"):-s142_(X,"t*") .
s143_(X,"t*"):-s142_(X,"f") .
d_dependsOn_(X,@new(s143,X,d_dependsOn,1..1),"t"):-choose(s143,X,d_dependsOn,1) .
d_dependsOn_(X,@new(s143,X,d_dependsOn,1..2),"t"):-choose(s143,X,d_dependsOn,2) .
choose(s143,X,d_dependsOn,2);choose(s143,X,d_dependsOn,1);choose(s143,X,d_dependsOn,0):-s143_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s143_(X,"t*") .
(C-1) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s144_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-1):-s143_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>1 .
2 {s144_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s143_(X,"t*") .


s145_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s145_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s146_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s145_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s146_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s145_(X,"t*") .


s147_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"t*") .
s148_(X,"f"):-s147_(X,"t*") .
s148_(X,"t*"):-s147_(X,"f") .
d_dependsOn_(X,@new(s148,X,d_dependsOn,1..1),"t"):-choose(s148,X,d_dependsOn,1) .
choose(s148,X,d_dependsOn,1);choose(s148,X,d_dependsOn,0):-s148_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s148_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s149_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s148_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s149_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s148_(X,"t*") .
s150_(X,"f"):-s149_(X,"t*") .
s150_(X,"t*"):-s149_(X,"f") .


s142_(X,"f");s145_(X,"f");s147_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*"):-s141_(X,"t*") .

s151_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
d_dependsOn_(X,@new(s151,X,d_dependsOn,1..1),"t"):-choose(s151,X,d_dependsOn,1) .
choose(s151,X,d_dependsOn,1);choose(s151,X,d_dependsOn,0):-s151_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s151_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s152_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s151_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s152_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s151_(X,"t*") .


s153_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s153_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s154_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s153_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s154_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s153_(X,"t*") .


s155_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"t*") .
s156_(X,"f"):-s155_(X,"t*") .
s156_(X,"t*"):-s155_(X,"f") .
d_dependsOn_(X,@new(s156,X,d_dependsOn,1..1),"t"):-choose(s156,X,d_dependsOn,1) .
choose(s156,X,d_dependsOn,1);choose(s156,X,d_dependsOn,0):-s156_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s156_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s157_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s156_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s157_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s156_(X,"t*") .
s158_(X,"f"):-s157_(X,"t*") .
s158_(X,"t*"):-s157_(X,"f") .


s151_(X,"f");s153_(X,"f");s155_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_(X,"f"):-s141_(X,"f") .
s131_(X,"t*");s141_(X,"t*"):-s130_(X,"t*") .
s159_(X,"t*"):-s128_(X,"t*") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*"):-s159_(X,"t*") .

s160_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
d_dependsOn_(X,@new(s160,X,d_dependsOn,1..1),"t"):-choose(s160,X,d_dependsOn,1) .
choose(s160,X,d_dependsOn,1);choose(s160,X,d_dependsOn,0):-s160_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s160_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s161_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s160_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s161_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s160_(X,"t*") .


s162_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s162_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s163_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s162_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s163_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s162_(X,"t*") .


s164_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"t*") .
s165_(X,"f"):-s164_(X,"t*") .
s165_(X,"t*"):-s164_(X,"f") .
d_dependsOn_(X,@new(s165,X,d_dependsOn,1..1),"t"):-choose(s165,X,d_dependsOn,1) .
choose(s165,X,d_dependsOn,1);choose(s165,X,d_dependsOn,0):-s165_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s165_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s166_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s165_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s166_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s165_(X,"t*") .
s167_(X,"f"):-s166_(X,"t*") .
s167_(X,"t*"):-s166_(X,"f") .


s160_(X,"f");s162_(X,"f");s164_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*"):-s159_(X,"t*") .

s168_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
d_dependsOn_(X,@new(s168,X,d_dependsOn,1..1),"t"):-choose(s168,X,d_dependsOn,1) .
choose(s168,X,d_dependsOn,1);choose(s168,X,d_dependsOn,0):-s168_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s168_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s169_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s168_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s169_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s168_(X,"t*") .


s170_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s170_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s171_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s170_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s171_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s170_(X,"t*") .


s172_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"t*") .
s173_(X,"f"):-s172_(X,"t*") .
s173_(X,"t*"):-s172_(X,"f") .
d_dependsOn_(X,@new(s173,X,d_dependsOn,1..1),"t"):-choose(s173,X,d_dependsOn,1) .
choose(s173,X,d_dependsOn,1);choose(s173,X,d_dependsOn,0):-s173_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s173_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s174_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s173_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s174_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s173_(X,"t*") .
s175_(X,"f"):-s174_(X,"t*") .
s175_(X,"t*"):-s174_(X,"f") .


s168_(X,"f");s170_(X,"f");s172_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*"):-s159_(X,"t*") .

s176_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
d_dependsOn_(X,@new(s176,X,d_dependsOn,1..1),"t"):-choose(s176,X,d_dependsOn,1) .
choose(s176,X,d_dependsOn,1);choose(s176,X,d_dependsOn,0):-s176_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s176_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s177_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s176_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s177_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s176_(X,"t*") .


s178_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s178_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s179_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s178_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s179_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s178_(X,"t*") .


s180_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"t*") .
s181_(X,"f"):-s180_(X,"t*") .
s181_(X,"t*"):-s180_(X,"f") .
d_dependsOn_(X,@new(s181,X,d_dependsOn,1..1),"t"):-choose(s181,X,d_dependsOn,1) .
choose(s181,X,d_dependsOn,1);choose(s181,X,d_dependsOn,0):-s181_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s181_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s182_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s181_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s182_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s181_(X,"t*") .
s183_(X,"f"):-s182_(X,"t*") .
s183_(X,"t*"):-s182_(X,"f") .


s176_(X,"f");s178_(X,"f");s180_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*"):-s159_(X,"t*") .

s184_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
d_dependsOn_(X,@new(s184,X,d_dependsOn,1..1),"t"):-choose(s184,X,d_dependsOn,1) .
choose(s184,X,d_dependsOn,1);choose(s184,X,d_dependsOn,0):-s184_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s184_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s185_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s184_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s185_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s184_(X,"t*") .


s186_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s186_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s187_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s186_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
0 {s187_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s186_(X,"t*") .


s188_(X,"t*"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"t*") .
s189_(X,"f"):-s188_(X,"t*") .
s189_(X,"t*"):-s188_(X,"f") .
d_dependsOn_(X,@new(s189,X,d_dependsOn,1..1),"t"):-choose(s189,X,d_dependsOn,1) .
choose(s189,X,d_dependsOn,1);choose(s189,X,d_dependsOn,0):-s189_(X,"t*") .
0 {d_dependsOn_(X,Y,"t"):const(Y)} 5:-s189_(X,"t*") .
(C-0) {d_dependsOn_(X,Y,"f"):d_dependsOn_(X,Y,"t*");s190_(Y,"f"):d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f")} (C-0):-s189_(X,"f"),#count {Y:d_dependsOn_(X,Y,"t*")}=C,C>0 .
1 {s190_(Y,"t*"):d_dependsOn_(X,Y,"t**")} 5:-s189_(X,"t*") .
s191_(X,"f"):-s190_(X,"t*") .
s191_(X,"t*"):-s190_(X,"f") .


s184_(X,"f");s186_(X,"f");s188_(X,"f"):-bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_(X,"f");bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_(X,"f"):-s159_(X,"f") .
s129_(X,"f");s159_(X,"f"):-s128_(X,"f") .
s0_(X,"t*");s64_(X,"t*");s128_(X,"t*"):-d_ProjectShape_(X,"t*") .

% Interpretation Rules

d_dependsOn_(X,Y,"t**"):-d_dependsOn_(X,Y,"t*"),not d_dependsOn_(X,Y,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_st_(X,Y,"t*"),not bnode_2cf0051e653c4815b23c2ea5ffc4ab8426_st_(X,Y,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_st_(X,Y,"t*"),not bnode_2cf0051e653c4815b23c2ea5ffc4ab8420_st_(X,Y,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_st_(X,Y,"t*"),not bnode_2cf0051e653c4815b23c2ea5ffc4ab8421_st_(X,Y,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_st_(X,Y,"t*"),not bnode_2cf0051e653c4815b23c2ea5ffc4ab8422_st_(X,Y,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_st_(X,Y,"t*"),not bnode_2cf0051e653c4815b23c2ea5ffc4ab8423_st_(X,Y,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_st_(X,Y,"t*"),not bnode_2cf0051e653c4815b23c2ea5ffc4ab8417_st_(X,Y,"f") .
bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_st_(X,Y,"t**"):-d_dependsOn_(X,Y,"t**"),bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_st_(X,Y,"t*"),not bnode_2cf0051e653c4815b23c2ea5ffc4ab8416_st_(X,Y,"f") .

% Program Constraints

:-d_dependsOn_(X,Y,"t"),d_dependsOn_(X,Y,"f") .
:-s5_(X,"f") .
:-s8_(X,"f") .
:-s12_(X,"f") .
:-s15_(X,"t*"),X!="d_Lib_Legacy" .
:-s15_(X,"f"),X="d_Lib_Legacy" .
:-s17_(X,"f") .
:-s21_(X,"f") .
:-s23_(X,"t*"),X!="d_Lib_PatchA" .
:-s23_(X,"f"),X="d_Lib_PatchA" .
:-s25_(X,"f") .
:-s29_(X,"f") .
:-s31_(X,"t*"),X!="d_Lib_PatchB" .
:-s31_(X,"f"),X="d_Lib_PatchB" .
:-s33_(X,"f") .
:-s37_(X,"f") .
:-s39_(X,"t*"),X!="d_Lib_PatchC" .
:-s39_(X,"f"),X="d_Lib_PatchC" .
:-s41_(X,"f") .
:-s45_(X,"f") .
:-s48_(X,"f") .
:-s51_(X,"f") .
:-s55_(X,"f") .
:-s57_(X,"t*"),X!="d_Lib_v2" .
:-s57_(X,"f"),X="d_Lib_v2" .
:-s59_(X,"f") .
:-s63_(X,"f") .
:-s70_(X,"f") .
:-s72_(X,"f") .
:-s76_(X,"f") .
:-s78_(X,"t*"),X!="d_Lib_v2" .
:-s78_(X,"f"),X="d_Lib_v2" .
:-s80_(X,"f") .
:-s84_(X,"f") .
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
:-s133_(X,"f") .
:-s136_(X,"f") .
:-s140_(X,"f") .
:-s144_(X,"f") .
:-s146_(X,"f") .
:-s150_(X,"f") .
:-s152_(X,"t*"),X!="d_Lib_v2" .
:-s152_(X,"f"),X="d_Lib_v2" .
:-s154_(X,"f") .
:-s158_(X,"f") .
:-s161_(X,"t*"),X!="d_Lib_Legacy" .
:-s161_(X,"f"),X="d_Lib_Legacy" .
:-s163_(X,"f") .
:-s167_(X,"f") .
:-s169_(X,"t*"),X!="d_Lib_PatchA" .
:-s169_(X,"f"),X="d_Lib_PatchA" .
:-s171_(X,"f") .
:-s175_(X,"f") .
:-s177_(X,"t*"),X!="d_Lib_PatchB" .
:-s177_(X,"f"),X="d_Lib_PatchB" .
:-s179_(X,"f") .
:-s183_(X,"f") .
:-s185_(X,"t*"),X!="d_Lib_PatchC" .
:-s185_(X,"f"),X="d_Lib_PatchC" .
:-s187_(X,"f") .
:-s191_(X,"f") .

% Change Set Rules

add(d_dependsOn(X,Y)):-d_dependsOn_(X,Y,"t**"),not d_dependsOn(X,Y) .
del(d_dependsOn(X,Y)):-d_dependsOn_(X,Y,"f"),d_dependsOn(X,Y) .
#minimize { 1@1,X,Y: d_dependsOn_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 100@2,A: add(A); 1@2,D: del(D) } .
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
