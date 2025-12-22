
% Graph Data

d_Server("d_MyServer") .
d_hasOS("d_MyServer","d_LegacyOS") .
d_hasGarbage("d_MyServer","d_File1") .
d_hasGarbage("d_MyServer","d_File2") .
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

targetNode("d_MyServer",d_MigrationShape) .

% Constants

const("d_Windows") .
const("d_AppB") .
const("d_AppA") .
const("d_Linux") .

% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_MigrationShape_("d_MyServer","t*"):-actualTarget("d_MyServer",d_MigrationShape) .

% Annotation Rules

d_hasGarbage_(X,Y,"t*"):-d_hasGarbage(X,Y) .
d_hasGarbage_(X,Y,"t*"):-d_hasGarbage_(X,Y,"t") .
bnode_271595436f33418ab1f5402b7d882ad121_st_(X,Y,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,_),d_hasGarbage_(X,Y,"t*") .
d_hasOS_(X,Y,"t*"):-d_hasOS(X,Y) .
d_hasOS_(X,Y,"t*"):-d_hasOS_(X,Y,"t") .
bnode_271595436f33418ab1f5402b7d882ad120_st_(X,Y,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,_),d_hasOS_(X,Y,"t*") .
bnode_271595436f33418ab1f5402b7d882ad124_st_(X,Y,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,_),d_hasOS_(X,Y,"t*") .
d_hasApp_(X,Y,"t*"):-d_hasApp(X,Y) .
d_hasApp_(X,Y,"t*"):-d_hasApp_(X,Y,"t") .
bnode_271595436f33418ab1f5402b7d882ad116_st_(X,Y,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,_),d_hasApp_(X,Y,"t*") .
bnode_271595436f33418ab1f5402b7d882ad117_st_(X,Y,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,_),d_hasApp_(X,Y,"t*") .
bnode_271595436f33418ab1f5402b7d882ad115_st_(X,Y,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,_),d_hasOS_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-d_MigrationShape_(X,"f") .
s1_(X,"t*"):-s0_(X,"t*") .
bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*"):-s1_(X,"t*") .

% sh:minCount 0 for bnode_271595436f33418ab1f5402b7d882ad121
s2_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s2_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s3_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s2_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
d_hasGarbage_(X,Y,"f"):-d_hasGarbage_(X,Y,"t*"),d_hasGarbage_(X,Y,"f") .
0 {s3_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s2_(X,"t*") .


% sh:maxCount 0 for bnode_271595436f33418ab1f5402b7d882ad121
s4_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
s5_(X,"f"):-s4_(X,"t*") .
s5_(X,"t*"):-s4_(X,"f") .
d_hasGarbage_(X,@new(s5,X,d_hasGarbage,1..1),"t"):-choose(s5,X,d_hasGarbage,1) .
choose(s5,X,d_hasGarbage,1);choose(s5,X,d_hasGarbage,0):-s5_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s5_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s6_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s5_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s6_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s5_(X,"t*") .


% universal for bnode_271595436f33418ab1f5402b7d882ad121
s7_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
s8_(X,"f"):-s7_(X,"t*") .
s8_(X,"t*"):-s7_(X,"f") .
d_hasGarbage_(X,@new(s8,X,d_hasGarbage,1..1),"t"):-choose(s8,X,d_hasGarbage,1) .
choose(s8,X,d_hasGarbage,1);choose(s8,X,d_hasGarbage,0):-s8_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s8_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s9_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s8_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s9_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s8_(X,"t*") .
s10_(X,"f"):-s9_(X,"t*") .
s10_(X,"t*"):-s9_(X,"f") .


s2_(X,"f");s4_(X,"f");s7_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*"):-s1_(X,"t*") .

s11_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
d_hasOS_(X,@new(s11,X,d_hasOS,1..1),"t"):-choose(s11,X,d_hasOS,1) .
choose(s11,X,d_hasOS,1);choose(s11,X,d_hasOS,0):-s11_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s11_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s12_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s11_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
d_hasOS_(X,Y,"f"):-d_hasOS_(X,Y,"t*"),d_hasOS_(X,Y,"f") .
1 {s12_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s11_(X,"t*") .


% sh:minCount 0 for bnode_271595436f33418ab1f5402b7d882ad120
s13_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s13_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s14_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s13_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s14_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s13_(X,"t*") .


% universal for bnode_271595436f33418ab1f5402b7d882ad120
s15_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
s16_(X,"f"):-s15_(X,"t*") .
s16_(X,"t*"):-s15_(X,"f") .
d_hasOS_(X,@new(s16,X,d_hasOS,1..1),"t"):-choose(s16,X,d_hasOS,1) .
choose(s16,X,d_hasOS,1);choose(s16,X,d_hasOS,0):-s16_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s16_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s17_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s16_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s17_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s16_(X,"t*") .
s18_(X,"f"):-s17_(X,"t*") .
s18_(X,"t*"):-s17_(X,"f") .


s11_(X,"f");s13_(X,"f");s15_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad121_(X,"f");bnode_271595436f33418ab1f5402b7d882ad120_(X,"f"):-s1_(X,"f") .
s19_(X,"t*"):-s0_(X,"t*") .
s20_(X,"f"):-s19_(X,"t*") .
s20_(X,"t*"):-s19_(X,"f") .
s21_(X,"f"):-s20_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*"):-s21_(X,"t*") .
bnode_271595436f33418ab1f5402b7d882ad124_(X,"f"):-s21_(X,"f") .

% sh:maxCount 0 for bnode_271595436f33418ab1f5402b7d882ad124
s22_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
s23_(X,"f"):-s22_(X,"t*") .
s23_(X,"t*"):-s22_(X,"f") .
d_hasOS_(X,@new(s23,X,d_hasOS,1..1),"t"):-choose(s23,X,d_hasOS,1) .
choose(s23,X,d_hasOS,1);choose(s23,X,d_hasOS,0):-s23_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s23_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s24_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s23_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s24_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s23_(X,"t*") .


% sh:minCount 0 for bnode_271595436f33418ab1f5402b7d882ad124
s25_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s25_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s26_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s25_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s26_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s25_(X,"t*") .


% universal for bnode_271595436f33418ab1f5402b7d882ad124
s27_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
s28_(X,"f"):-s27_(X,"t*") .
s28_(X,"t*"):-s27_(X,"f") .
d_hasOS_(X,@new(s28,X,d_hasOS,1..1),"t"):-choose(s28,X,d_hasOS,1) .
choose(s28,X,d_hasOS,1);choose(s28,X,d_hasOS,0):-s28_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s28_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s29_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s28_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s29_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s28_(X,"t*") .
s30_(X,"f"):-s29_(X,"t*") .
s30_(X,"t*"):-s29_(X,"f") .


s22_(X,"f");s25_(X,"f");s27_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"f") .
s31_(X,"f"):-s20_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*"):-s31_(X,"t*") .

s32_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
d_hasApp_(X,@new(s32,X,d_hasApp,1..1),"t"):-choose(s32,X,d_hasApp,1) .
choose(s32,X,d_hasApp,1);choose(s32,X,d_hasApp,0):-s32_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s32_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s33_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s32_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
d_hasApp_(X,Y,"f"):-d_hasApp_(X,Y,"t*"),d_hasApp_(X,Y,"f") .
1 {s33_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s32_(X,"t*") .


% sh:minCount 0 for bnode_271595436f33418ab1f5402b7d882ad116
s34_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s34_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s35_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s34_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s35_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s34_(X,"t*") .


% universal for bnode_271595436f33418ab1f5402b7d882ad116
s36_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
s37_(X,"f"):-s36_(X,"t*") .
s37_(X,"t*"):-s36_(X,"f") .
d_hasApp_(X,@new(s37,X,d_hasApp,1..1),"t"):-choose(s37,X,d_hasApp,1) .
choose(s37,X,d_hasApp,1);choose(s37,X,d_hasApp,0):-s37_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s37_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s38_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s37_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s38_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s37_(X,"t*") .
s39_(X,"f"):-s38_(X,"t*") .
s39_(X,"t*"):-s38_(X,"f") .


s32_(X,"f");s34_(X,"f");s36_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*"):-s31_(X,"t*") .

s40_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
d_hasApp_(X,@new(s40,X,d_hasApp,1..1),"t"):-choose(s40,X,d_hasApp,1) .
choose(s40,X,d_hasApp,1);choose(s40,X,d_hasApp,0):-s40_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s40_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s41_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s40_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s41_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s40_(X,"t*") .


% sh:minCount 0 for bnode_271595436f33418ab1f5402b7d882ad117
s42_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s42_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s43_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s42_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s43_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s42_(X,"t*") .


% universal for bnode_271595436f33418ab1f5402b7d882ad117
s44_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
s45_(X,"f"):-s44_(X,"t*") .
s45_(X,"t*"):-s44_(X,"f") .
d_hasApp_(X,@new(s45,X,d_hasApp,1..1),"t"):-choose(s45,X,d_hasApp,1) .
choose(s45,X,d_hasApp,1);choose(s45,X,d_hasApp,0):-s45_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s45_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s46_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s45_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s46_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s45_(X,"t*") .
s47_(X,"f"):-s46_(X,"t*") .
s47_(X,"t*"):-s46_(X,"f") .


s40_(X,"f");s42_(X,"f");s44_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*"):-s31_(X,"t*") .

s48_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
d_hasOS_(X,@new(s48,X,d_hasOS,1..1),"t"):-choose(s48,X,d_hasOS,1) .
choose(s48,X,d_hasOS,1);choose(s48,X,d_hasOS,0):-s48_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s48_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s49_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s48_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s49_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s48_(X,"t*") .


% sh:minCount 0 for bnode_271595436f33418ab1f5402b7d882ad115
s50_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s50_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s51_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s50_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s51_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s50_(X,"t*") .


% universal for bnode_271595436f33418ab1f5402b7d882ad115
s52_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
s53_(X,"f"):-s52_(X,"t*") .
s53_(X,"t*"):-s52_(X,"f") .
d_hasOS_(X,@new(s53,X,d_hasOS,1..1),"t"):-choose(s53,X,d_hasOS,1) .
choose(s53,X,d_hasOS,1);choose(s53,X,d_hasOS,0):-s53_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s53_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s54_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s53_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s54_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s53_(X,"t*") .
s55_(X,"f"):-s54_(X,"t*") .
s55_(X,"t*"):-s54_(X,"f") .


s48_(X,"f");s50_(X,"f");s52_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad116_(X,"f");bnode_271595436f33418ab1f5402b7d882ad117_(X,"f");bnode_271595436f33418ab1f5402b7d882ad115_(X,"f"):-s31_(X,"f") .
s21_(X,"t*");s31_(X,"t*"):-s20_(X,"t*") .
s1_(X,"f");s19_(X,"f"):-s0_(X,"f") .
s56_(X,"f"):-d_MigrationShape_(X,"f") .
s57_(X,"t*"):-s56_(X,"t*") .
s58_(X,"f"):-s57_(X,"t*") .
s58_(X,"t*"):-s57_(X,"f") .
s59_(X,"f"):-s58_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*"):-s59_(X,"t*") .
bnode_271595436f33418ab1f5402b7d882ad124_(X,"f"):-s59_(X,"f") .

s60_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s60_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s61_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s60_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s61_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s60_(X,"t*") .


s62_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
s63_(X,"f"):-s62_(X,"t*") .
s63_(X,"t*"):-s62_(X,"f") .
d_hasOS_(X,@new(s63,X,d_hasOS,1..1),"t"):-choose(s63,X,d_hasOS,1) .
choose(s63,X,d_hasOS,1);choose(s63,X,d_hasOS,0):-s63_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s63_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s64_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s63_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s64_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s63_(X,"t*") .


s65_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
s66_(X,"f"):-s65_(X,"t*") .
s66_(X,"t*"):-s65_(X,"f") .
d_hasOS_(X,@new(s66,X,d_hasOS,1..1),"t"):-choose(s66,X,d_hasOS,1) .
choose(s66,X,d_hasOS,1);choose(s66,X,d_hasOS,0):-s66_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s66_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s67_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s66_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s67_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s66_(X,"t*") .
s68_(X,"f"):-s67_(X,"t*") .
s68_(X,"t*"):-s67_(X,"f") .


s60_(X,"f");s62_(X,"f");s65_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"f") .
s69_(X,"f"):-s58_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*"):-s69_(X,"t*") .

s70_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
s71_(X,"f"):-s70_(X,"t*") .
s71_(X,"t*"):-s70_(X,"f") .
d_hasGarbage_(X,@new(s71,X,d_hasGarbage,1..1),"t"):-choose(s71,X,d_hasGarbage,1) .
choose(s71,X,d_hasGarbage,1);choose(s71,X,d_hasGarbage,0):-s71_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s71_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s72_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s71_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s72_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s71_(X,"t*") .


s73_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s73_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s74_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s73_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
0 {s74_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s73_(X,"t*") .


s75_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
s76_(X,"f"):-s75_(X,"t*") .
s76_(X,"t*"):-s75_(X,"f") .
d_hasGarbage_(X,@new(s76,X,d_hasGarbage,1..1),"t"):-choose(s76,X,d_hasGarbage,1) .
choose(s76,X,d_hasGarbage,1);choose(s76,X,d_hasGarbage,0):-s76_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s76_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s77_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s76_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s77_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s76_(X,"t*") .
s78_(X,"f"):-s77_(X,"t*") .
s78_(X,"t*"):-s77_(X,"f") .


s70_(X,"f");s73_(X,"f");s75_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*"):-s69_(X,"t*") .

s79_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
d_hasOS_(X,@new(s79,X,d_hasOS,1..1),"t"):-choose(s79,X,d_hasOS,1) .
choose(s79,X,d_hasOS,1);choose(s79,X,d_hasOS,0):-s79_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s79_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s80_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s79_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s80_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s79_(X,"t*") .


s81_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s81_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s82_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s81_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s82_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s81_(X,"t*") .


s83_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
s84_(X,"f"):-s83_(X,"t*") .
s84_(X,"t*"):-s83_(X,"f") .
d_hasOS_(X,@new(s84,X,d_hasOS,1..1),"t"):-choose(s84,X,d_hasOS,1) .
choose(s84,X,d_hasOS,1);choose(s84,X,d_hasOS,0):-s84_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s84_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s85_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s84_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s85_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s84_(X,"t*") .
s86_(X,"f"):-s85_(X,"t*") .
s86_(X,"t*"):-s85_(X,"f") .


s79_(X,"f");s81_(X,"f");s83_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad121_(X,"f");bnode_271595436f33418ab1f5402b7d882ad120_(X,"f"):-s69_(X,"f") .
s59_(X,"t*");s69_(X,"t*"):-s58_(X,"t*") .
s87_(X,"t*"):-s56_(X,"t*") .
bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*"):-s87_(X,"t*") .

s88_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
d_hasApp_(X,@new(s88,X,d_hasApp,1..1),"t"):-choose(s88,X,d_hasApp,1) .
choose(s88,X,d_hasApp,1);choose(s88,X,d_hasApp,0):-s88_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s88_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s89_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s88_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s89_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s88_(X,"t*") .


s90_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s90_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s91_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s90_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s91_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s90_(X,"t*") .


s92_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
s93_(X,"f"):-s92_(X,"t*") .
s93_(X,"t*"):-s92_(X,"f") .
d_hasApp_(X,@new(s93,X,d_hasApp,1..1),"t"):-choose(s93,X,d_hasApp,1) .
choose(s93,X,d_hasApp,1);choose(s93,X,d_hasApp,0):-s93_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s93_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s94_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s93_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s94_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s93_(X,"t*") .
s95_(X,"f"):-s94_(X,"t*") .
s95_(X,"t*"):-s94_(X,"f") .


s88_(X,"f");s90_(X,"f");s92_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*"):-s87_(X,"t*") .

s96_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
d_hasApp_(X,@new(s96,X,d_hasApp,1..1),"t"):-choose(s96,X,d_hasApp,1) .
choose(s96,X,d_hasApp,1);choose(s96,X,d_hasApp,0):-s96_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s96_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s97_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s96_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s97_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s96_(X,"t*") .


s98_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s98_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s99_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s98_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s99_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s98_(X,"t*") .


s100_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
s101_(X,"f"):-s100_(X,"t*") .
s101_(X,"t*"):-s100_(X,"f") .
d_hasApp_(X,@new(s101,X,d_hasApp,1..1),"t"):-choose(s101,X,d_hasApp,1) .
choose(s101,X,d_hasApp,1);choose(s101,X,d_hasApp,0):-s101_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s101_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s102_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s101_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s102_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s101_(X,"t*") .
s103_(X,"f"):-s102_(X,"t*") .
s103_(X,"t*"):-s102_(X,"f") .


s96_(X,"f");s98_(X,"f");s100_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*"):-s87_(X,"t*") .

s104_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
d_hasOS_(X,@new(s104,X,d_hasOS,1..1),"t"):-choose(s104,X,d_hasOS,1) .
choose(s104,X,d_hasOS,1);choose(s104,X,d_hasOS,0):-s104_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s104_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s105_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s104_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s105_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s104_(X,"t*") .


s106_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s106_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s107_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s106_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s107_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s106_(X,"t*") .


s108_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
s109_(X,"f"):-s108_(X,"t*") .
s109_(X,"t*"):-s108_(X,"f") .
d_hasOS_(X,@new(s109,X,d_hasOS,1..1),"t"):-choose(s109,X,d_hasOS,1) .
choose(s109,X,d_hasOS,1);choose(s109,X,d_hasOS,0):-s109_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s109_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s110_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s109_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s110_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s109_(X,"t*") .
s111_(X,"f"):-s110_(X,"t*") .
s111_(X,"t*"):-s110_(X,"f") .


s104_(X,"f");s106_(X,"f");s108_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad116_(X,"f");bnode_271595436f33418ab1f5402b7d882ad117_(X,"f");bnode_271595436f33418ab1f5402b7d882ad115_(X,"f"):-s87_(X,"f") .
s57_(X,"f");s87_(X,"f"):-s56_(X,"f") .
s112_(X,"f"):-d_MigrationShape_(X,"f") .
s113_(X,"t*"):-s112_(X,"t*") .
bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*"):-s113_(X,"t*") .
bnode_271595436f33418ab1f5402b7d882ad124_(X,"f"):-s113_(X,"f") .

s114_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
s115_(X,"f"):-s114_(X,"t*") .
s115_(X,"t*"):-s114_(X,"f") .
d_hasOS_(X,@new(s115,X,d_hasOS,1..1),"t"):-choose(s115,X,d_hasOS,1) .
choose(s115,X,d_hasOS,1);choose(s115,X,d_hasOS,0):-s115_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s115_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s116_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s115_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s116_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s115_(X,"t*") .


s117_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s117_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s118_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s117_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s118_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s117_(X,"t*") .


s119_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"t*") .
s120_(X,"f"):-s119_(X,"t*") .
s120_(X,"t*"):-s119_(X,"f") .
d_hasOS_(X,@new(s120,X,d_hasOS,1..1),"t"):-choose(s120,X,d_hasOS,1) .
choose(s120,X,d_hasOS,1);choose(s120,X,d_hasOS,0):-s120_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s120_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s121_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s120_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s121_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s120_(X,"t*") .
s122_(X,"f"):-s121_(X,"t*") .
s122_(X,"t*"):-s121_(X,"f") .


s114_(X,"f");s117_(X,"f");s119_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad124_(X,"f") .
s123_(X,"t*"):-s112_(X,"t*") .
s124_(X,"f"):-s123_(X,"t*") .
s124_(X,"t*"):-s123_(X,"f") .
s125_(X,"f"):-s124_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*"):-s125_(X,"t*") .

s126_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s126_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s127_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s126_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
0 {s127_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s126_(X,"t*") .


s128_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
s129_(X,"f"):-s128_(X,"t*") .
s129_(X,"t*"):-s128_(X,"f") .
d_hasGarbage_(X,@new(s129,X,d_hasGarbage,1..1),"t"):-choose(s129,X,d_hasGarbage,1) .
choose(s129,X,d_hasGarbage,1);choose(s129,X,d_hasGarbage,0):-s129_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s129_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s130_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s129_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s130_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s129_(X,"t*") .


s131_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"t*") .
s132_(X,"f"):-s131_(X,"t*") .
s132_(X,"t*"):-s131_(X,"f") .
d_hasGarbage_(X,@new(s132,X,d_hasGarbage,1..1),"t"):-choose(s132,X,d_hasGarbage,1) .
choose(s132,X,d_hasGarbage,1);choose(s132,X,d_hasGarbage,0):-s132_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s132_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s133_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s132_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s133_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s132_(X,"t*") .
s134_(X,"f"):-s133_(X,"t*") .
s134_(X,"t*"):-s133_(X,"f") .


s126_(X,"f");s128_(X,"f");s131_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad121_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*"):-s125_(X,"t*") .

s135_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
d_hasOS_(X,@new(s135,X,d_hasOS,1..1),"t"):-choose(s135,X,d_hasOS,1) .
choose(s135,X,d_hasOS,1);choose(s135,X,d_hasOS,0):-s135_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s135_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s136_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s135_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s136_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s135_(X,"t*") .


s137_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s137_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s138_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s137_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s138_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s137_(X,"t*") .


s139_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"t*") .
s140_(X,"f"):-s139_(X,"t*") .
s140_(X,"t*"):-s139_(X,"f") .
d_hasOS_(X,@new(s140,X,d_hasOS,1..1),"t"):-choose(s140,X,d_hasOS,1) .
choose(s140,X,d_hasOS,1);choose(s140,X,d_hasOS,0):-s140_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s140_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s141_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s140_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s141_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s140_(X,"t*") .
s142_(X,"f"):-s141_(X,"t*") .
s142_(X,"t*"):-s141_(X,"f") .


s135_(X,"f");s137_(X,"f");s139_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad120_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad121_(X,"f");bnode_271595436f33418ab1f5402b7d882ad120_(X,"f"):-s125_(X,"f") .
s143_(X,"f"):-s124_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*"):-s143_(X,"t*") .

s144_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
d_hasApp_(X,@new(s144,X,d_hasApp,1..1),"t"):-choose(s144,X,d_hasApp,1) .
choose(s144,X,d_hasApp,1);choose(s144,X,d_hasApp,0):-s144_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s144_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s145_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s144_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s145_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s144_(X,"t*") .


s146_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s146_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s147_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s146_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s147_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s146_(X,"t*") .


s148_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"t*") .
s149_(X,"f"):-s148_(X,"t*") .
s149_(X,"t*"):-s148_(X,"f") .
d_hasApp_(X,@new(s149,X,d_hasApp,1..1),"t"):-choose(s149,X,d_hasApp,1) .
choose(s149,X,d_hasApp,1);choose(s149,X,d_hasApp,0):-s149_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s149_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s150_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s149_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s150_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s149_(X,"t*") .
s151_(X,"f"):-s150_(X,"t*") .
s151_(X,"t*"):-s150_(X,"f") .


s144_(X,"f");s146_(X,"f");s148_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad116_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*"):-s143_(X,"t*") .

s152_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
d_hasApp_(X,@new(s152,X,d_hasApp,1..1),"t"):-choose(s152,X,d_hasApp,1) .
choose(s152,X,d_hasApp,1);choose(s152,X,d_hasApp,0):-s152_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s152_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s153_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s152_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s153_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s152_(X,"t*") .


s154_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s154_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s155_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s154_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s155_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s154_(X,"t*") .


s156_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"t*") .
s157_(X,"f"):-s156_(X,"t*") .
s157_(X,"t*"):-s156_(X,"f") .
d_hasApp_(X,@new(s157,X,d_hasApp,1..1),"t"):-choose(s157,X,d_hasApp,1) .
choose(s157,X,d_hasApp,1);choose(s157,X,d_hasApp,0):-s157_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s157_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s158_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s157_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s158_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s157_(X,"t*") .
s159_(X,"f"):-s158_(X,"t*") .
s159_(X,"t*"):-s158_(X,"f") .


s152_(X,"f");s154_(X,"f");s156_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad117_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*"):-s143_(X,"t*") .

s160_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
d_hasOS_(X,@new(s160,X,d_hasOS,1..1),"t"):-choose(s160,X,d_hasOS,1) .
choose(s160,X,d_hasOS,1);choose(s160,X,d_hasOS,0):-s160_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s160_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s161_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s160_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s161_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s160_(X,"t*") .


s162_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s162_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s163_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s162_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s163_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s162_(X,"t*") .


s164_(X,"t*"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"t*") .
s165_(X,"f"):-s164_(X,"t*") .
s165_(X,"t*"):-s164_(X,"f") .
d_hasOS_(X,@new(s165,X,d_hasOS,1..1),"t"):-choose(s165,X,d_hasOS,1) .
choose(s165,X,d_hasOS,1);choose(s165,X,d_hasOS,0):-s165_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s165_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s166_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s165_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s166_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s165_(X,"t*") .
s167_(X,"f"):-s166_(X,"t*") .
s167_(X,"t*"):-s166_(X,"f") .


s160_(X,"f");s162_(X,"f");s164_(X,"f"):-bnode_271595436f33418ab1f5402b7d882ad115_(X,"f") .
bnode_271595436f33418ab1f5402b7d882ad116_(X,"f");bnode_271595436f33418ab1f5402b7d882ad117_(X,"f");bnode_271595436f33418ab1f5402b7d882ad115_(X,"f"):-s143_(X,"f") .
s125_(X,"t*");s143_(X,"t*"):-s124_(X,"t*") .
s113_(X,"f");s123_(X,"f"):-s112_(X,"f") .
s0_(X,"t*");s56_(X,"t*");s112_(X,"t*"):-d_MigrationShape_(X,"t*") .

% Interpretation Rules

d_hasGarbage_(X,Y,"t**"):-d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f") .
bnode_271595436f33418ab1f5402b7d882ad121_st_(X,Y,"t**"):-d_hasGarbage_(X,Y,"t**"),bnode_271595436f33418ab1f5402b7d882ad121_st_(X,Y,"t*"),not bnode_271595436f33418ab1f5402b7d882ad121_st_(X,Y,"f") .
d_hasOS_(X,Y,"t**"):-d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f") .
bnode_271595436f33418ab1f5402b7d882ad120_st_(X,Y,"t**"):-d_hasOS_(X,Y,"t**"),bnode_271595436f33418ab1f5402b7d882ad120_st_(X,Y,"t*"),not bnode_271595436f33418ab1f5402b7d882ad120_st_(X,Y,"f") .
bnode_271595436f33418ab1f5402b7d882ad124_st_(X,Y,"t**"):-d_hasOS_(X,Y,"t**"),bnode_271595436f33418ab1f5402b7d882ad124_st_(X,Y,"t*"),not bnode_271595436f33418ab1f5402b7d882ad124_st_(X,Y,"f") .
d_hasApp_(X,Y,"t**"):-d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f") .
bnode_271595436f33418ab1f5402b7d882ad116_st_(X,Y,"t**"):-d_hasApp_(X,Y,"t**"),bnode_271595436f33418ab1f5402b7d882ad116_st_(X,Y,"t*"),not bnode_271595436f33418ab1f5402b7d882ad116_st_(X,Y,"f") .
bnode_271595436f33418ab1f5402b7d882ad117_st_(X,Y,"t**"):-d_hasApp_(X,Y,"t**"),bnode_271595436f33418ab1f5402b7d882ad117_st_(X,Y,"t*"),not bnode_271595436f33418ab1f5402b7d882ad117_st_(X,Y,"f") .
bnode_271595436f33418ab1f5402b7d882ad115_st_(X,Y,"t**"):-d_hasOS_(X,Y,"t**"),bnode_271595436f33418ab1f5402b7d882ad115_st_(X,Y,"t*"),not bnode_271595436f33418ab1f5402b7d882ad115_st_(X,Y,"f") .

% Program Constraints

:-d_hasGarbage_(X,Y,"t"),d_hasGarbage_(X,Y,"f") .
:-s3_(X,"f") .
:-s6_(X,"f") .
:-s10_(X,"f") .
:-d_hasOS_(X,Y,"t"),d_hasOS_(X,Y,"f") .
:-s12_(X,"t*"),X!="d_Windows" .
:-s12_(X,"f"),X="d_Windows" .
:-s14_(X,"f") .
:-s18_(X,"f") .
:-s24_(X,"f") .
:-s26_(X,"f") .
:-s30_(X,"f") .
:-d_hasApp_(X,Y,"t"),d_hasApp_(X,Y,"f") .
:-s33_(X,"t*"),X!="d_AppA" .
:-s33_(X,"f"),X="d_AppA" .
:-s35_(X,"f") .
:-s39_(X,"f") .
:-s41_(X,"t*"),X!="d_AppB" .
:-s41_(X,"f"),X="d_AppB" .
:-s43_(X,"f") .
:-s47_(X,"f") .
:-s49_(X,"t*"),X!="d_Linux" .
:-s49_(X,"f"),X="d_Linux" .
:-s51_(X,"f") .
:-s55_(X,"f") .
:-s61_(X,"f") .
:-s64_(X,"f") .
:-s68_(X,"f") .
:-s72_(X,"f") .
:-s74_(X,"f") .
:-s78_(X,"f") .
:-s80_(X,"t*"),X!="d_Windows" .
:-s80_(X,"f"),X="d_Windows" .
:-s82_(X,"f") .
:-s86_(X,"f") .
:-s89_(X,"t*"),X!="d_AppA" .
:-s89_(X,"f"),X="d_AppA" .
:-s91_(X,"f") .
:-s95_(X,"f") .
:-s97_(X,"t*"),X!="d_AppB" .
:-s97_(X,"f"),X="d_AppB" .
:-s99_(X,"f") .
:-s103_(X,"f") .
:-s105_(X,"t*"),X!="d_Linux" .
:-s105_(X,"f"),X="d_Linux" .
:-s107_(X,"f") .
:-s111_(X,"f") .
:-s116_(X,"f") .
:-s118_(X,"f") .
:-s122_(X,"f") .
:-s127_(X,"f") .
:-s130_(X,"f") .
:-s134_(X,"f") .
:-s136_(X,"t*"),X!="d_Windows" .
:-s136_(X,"f"),X="d_Windows" .
:-s138_(X,"f") .
:-s142_(X,"f") .
:-s145_(X,"t*"),X!="d_AppA" .
:-s145_(X,"f"),X="d_AppA" .
:-s147_(X,"f") .
:-s151_(X,"f") .
:-s153_(X,"t*"),X!="d_AppB" .
:-s153_(X,"f"),X="d_AppB" .
:-s155_(X,"f") .
:-s159_(X,"f") .
:-s161_(X,"t*"),X!="d_Linux" .
:-s161_(X,"f"),X="d_Linux" .
:-s163_(X,"f") .
:-s167_(X,"f") .

% Change Set Rules

add(d_hasGarbage(X,Y)):-d_hasGarbage_(X,Y,"t**"),not d_hasGarbage(X,Y) .
del(d_hasGarbage(X,Y)):-d_hasGarbage_(X,Y,"f"),d_hasGarbage(X,Y) .
#minimize { 1@1,X,Y: d_hasGarbage_(X,Y,"t"), const(Y) } .
add(d_hasOS(X,Y)):-d_hasOS_(X,Y,"t**"),not d_hasOS(X,Y) .
del(d_hasOS(X,Y)):-d_hasOS_(X,Y,"f"),d_hasOS(X,Y) .
#minimize { 1@1,X,Y: d_hasOS_(X,Y,"t"), const(Y) } .
add(d_hasApp(X,Y)):-d_hasApp_(X,Y,"t**"),not d_hasApp(X,Y) .
del(d_hasApp(X,Y)):-d_hasApp_(X,Y,"f"),d_hasApp(X,Y) .
#minimize { 1@1,X,Y: d_hasApp_(X,Y,"t"), const(Y) } .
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
