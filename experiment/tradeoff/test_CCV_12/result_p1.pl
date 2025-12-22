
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

d_hasApp_(X,Y,"t*"):-d_hasApp(X,Y) .
d_hasApp_(X,Y,"t*"):-d_hasApp_(X,Y,"t") .
bnode_e05332184ca944c490ddc14841b4764e24_st_(X,Y,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,_),d_hasApp_(X,Y,"t*") .
d_hasOS_(X,Y,"t*"):-d_hasOS(X,Y) .
d_hasOS_(X,Y,"t*"):-d_hasOS_(X,Y,"t") .
bnode_e05332184ca944c490ddc14841b4764e23_st_(X,Y,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,_),d_hasOS_(X,Y,"t*") .
bnode_e05332184ca944c490ddc14841b4764e25_st_(X,Y,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,_),d_hasApp_(X,Y,"t*") .
bnode_e05332184ca944c490ddc14841b4764e28_st_(X,Y,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,_),d_hasOS_(X,Y,"t*") .
d_hasGarbage_(X,Y,"t*"):-d_hasGarbage(X,Y) .
d_hasGarbage_(X,Y,"t*"):-d_hasGarbage_(X,Y,"t") .
bnode_e05332184ca944c490ddc14841b4764e29_st_(X,Y,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,_),d_hasGarbage_(X,Y,"t*") .
bnode_e05332184ca944c490ddc14841b4764e32_st_(X,Y,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,_),d_hasOS_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-d_MigrationShape_(X,"f") .
s1_(X,"t*"):-s0_(X,"t*") .
s2_(X,"f"):-s1_(X,"t*") .
s2_(X,"t*"):-s1_(X,"f") .
s3_(X,"f"):-s2_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*"):-s3_(X,"t*") .

s4_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
d_hasApp_(X,@new(s4,X,d_hasApp,1..1),"t"):-choose(s4,X,d_hasApp,1) .
choose(s4,X,d_hasApp,1);choose(s4,X,d_hasApp,0):-s4_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s4_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s5_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
d_hasApp_(X,Y,"f"):-d_hasApp_(X,Y,"t*"),d_hasApp_(X,Y,"f") .
1 {s5_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s4_(X,"t*") .


% sh:minCount 0 for bnode_e05332184ca944c490ddc14841b4764e24
s6_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s6_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s7_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s6_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s7_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s6_(X,"t*") .


% universal for bnode_e05332184ca944c490ddc14841b4764e24
s8_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
s9_(X,"f"):-s8_(X,"t*") .
s9_(X,"t*"):-s8_(X,"f") .
d_hasApp_(X,@new(s9,X,d_hasApp,1..1),"t"):-choose(s9,X,d_hasApp,1) .
choose(s9,X,d_hasApp,1);choose(s9,X,d_hasApp,0):-s9_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s9_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s10_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s9_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s10_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s9_(X,"t*") .
s11_(X,"f"):-s10_(X,"t*") .
s11_(X,"t*"):-s10_(X,"f") .


s4_(X,"f");s6_(X,"f");s8_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*"):-s3_(X,"t*") .

s12_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
d_hasOS_(X,@new(s12,X,d_hasOS,1..1),"t"):-choose(s12,X,d_hasOS,1) .
choose(s12,X,d_hasOS,1);choose(s12,X,d_hasOS,0):-s12_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s12_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s13_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s12_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
d_hasOS_(X,Y,"f"):-d_hasOS_(X,Y,"t*"),d_hasOS_(X,Y,"f") .
1 {s13_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s12_(X,"t*") .


% sh:minCount 0 for bnode_e05332184ca944c490ddc14841b4764e23
s14_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s14_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s15_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s14_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s15_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s14_(X,"t*") .


% universal for bnode_e05332184ca944c490ddc14841b4764e23
s16_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
s17_(X,"f"):-s16_(X,"t*") .
s17_(X,"t*"):-s16_(X,"f") .
d_hasOS_(X,@new(s17,X,d_hasOS,1..1),"t"):-choose(s17,X,d_hasOS,1) .
choose(s17,X,d_hasOS,1);choose(s17,X,d_hasOS,0):-s17_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s17_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s18_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s17_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s18_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s17_(X,"t*") .
s19_(X,"f"):-s18_(X,"t*") .
s19_(X,"t*"):-s18_(X,"f") .


s12_(X,"f");s14_(X,"f");s16_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*"):-s3_(X,"t*") .

s20_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
d_hasApp_(X,@new(s20,X,d_hasApp,1..1),"t"):-choose(s20,X,d_hasApp,1) .
choose(s20,X,d_hasApp,1);choose(s20,X,d_hasApp,0):-s20_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s20_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s21_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s20_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s21_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s20_(X,"t*") .


% sh:minCount 0 for bnode_e05332184ca944c490ddc14841b4764e25
s22_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s22_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s23_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s22_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s23_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s22_(X,"t*") .


% universal for bnode_e05332184ca944c490ddc14841b4764e25
s24_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
s25_(X,"f"):-s24_(X,"t*") .
s25_(X,"t*"):-s24_(X,"f") .
d_hasApp_(X,@new(s25,X,d_hasApp,1..1),"t"):-choose(s25,X,d_hasApp,1) .
choose(s25,X,d_hasApp,1);choose(s25,X,d_hasApp,0):-s25_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s25_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s26_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s25_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s26_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s25_(X,"t*") .
s27_(X,"f"):-s26_(X,"t*") .
s27_(X,"t*"):-s26_(X,"f") .


s20_(X,"f");s22_(X,"f");s24_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e24_(X,"f");bnode_e05332184ca944c490ddc14841b4764e23_(X,"f");bnode_e05332184ca944c490ddc14841b4764e25_(X,"f"):-s3_(X,"f") .
s28_(X,"f"):-s2_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*"):-s28_(X,"t*") .

s29_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
d_hasOS_(X,@new(s29,X,d_hasOS,1..1),"t"):-choose(s29,X,d_hasOS,1) .
choose(s29,X,d_hasOS,1);choose(s29,X,d_hasOS,0):-s29_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s29_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s30_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s29_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s30_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s29_(X,"t*") .


% sh:minCount 0 for bnode_e05332184ca944c490ddc14841b4764e28
s31_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s31_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s32_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s31_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s32_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s31_(X,"t*") .


% universal for bnode_e05332184ca944c490ddc14841b4764e28
s33_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
s34_(X,"f"):-s33_(X,"t*") .
s34_(X,"t*"):-s33_(X,"f") .
d_hasOS_(X,@new(s34,X,d_hasOS,1..1),"t"):-choose(s34,X,d_hasOS,1) .
choose(s34,X,d_hasOS,1);choose(s34,X,d_hasOS,0):-s34_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s34_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s35_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s34_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s35_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s34_(X,"t*") .
s36_(X,"f"):-s35_(X,"t*") .
s36_(X,"t*"):-s35_(X,"f") .


s29_(X,"f");s31_(X,"f");s33_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*"):-s28_(X,"t*") .

% sh:minCount 0 for bnode_e05332184ca944c490ddc14841b4764e29
s37_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s37_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s38_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s37_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
d_hasGarbage_(X,Y,"f"):-d_hasGarbage_(X,Y,"t*"),d_hasGarbage_(X,Y,"f") .
0 {s38_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s37_(X,"t*") .


% sh:maxCount 0 for bnode_e05332184ca944c490ddc14841b4764e29
s39_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
s40_(X,"f"):-s39_(X,"t*") .
s40_(X,"t*"):-s39_(X,"f") .
d_hasGarbage_(X,@new(s40,X,d_hasGarbage,1..1),"t"):-choose(s40,X,d_hasGarbage,1) .
choose(s40,X,d_hasGarbage,1);choose(s40,X,d_hasGarbage,0):-s40_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s40_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s41_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s40_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s41_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s40_(X,"t*") .


% universal for bnode_e05332184ca944c490ddc14841b4764e29
s42_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
s43_(X,"f"):-s42_(X,"t*") .
s43_(X,"t*"):-s42_(X,"f") .
d_hasGarbage_(X,@new(s43,X,d_hasGarbage,1..1),"t"):-choose(s43,X,d_hasGarbage,1) .
choose(s43,X,d_hasGarbage,1);choose(s43,X,d_hasGarbage,0):-s43_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s43_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s44_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s43_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s44_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s43_(X,"t*") .
s45_(X,"f"):-s44_(X,"t*") .
s45_(X,"t*"):-s44_(X,"f") .


s37_(X,"f");s39_(X,"f");s42_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e28_(X,"f");bnode_e05332184ca944c490ddc14841b4764e29_(X,"f"):-s28_(X,"f") .
s3_(X,"t*");s28_(X,"t*"):-s2_(X,"t*") .
s46_(X,"t*"):-s0_(X,"t*") .
bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*"):-s46_(X,"t*") .
bnode_e05332184ca944c490ddc14841b4764e32_(X,"f"):-s46_(X,"f") .

% sh:maxCount 0 for bnode_e05332184ca944c490ddc14841b4764e32
s47_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
s48_(X,"f"):-s47_(X,"t*") .
s48_(X,"t*"):-s47_(X,"f") .
d_hasOS_(X,@new(s48,X,d_hasOS,1..1),"t"):-choose(s48,X,d_hasOS,1) .
choose(s48,X,d_hasOS,1);choose(s48,X,d_hasOS,0):-s48_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s48_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s49_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s48_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s49_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s48_(X,"t*") .


% sh:minCount 0 for bnode_e05332184ca944c490ddc14841b4764e32
s50_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s50_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s51_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s50_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s51_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s50_(X,"t*") .


% universal for bnode_e05332184ca944c490ddc14841b4764e32
s52_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
s53_(X,"f"):-s52_(X,"t*") .
s53_(X,"t*"):-s52_(X,"f") .
d_hasOS_(X,@new(s53,X,d_hasOS,1..1),"t"):-choose(s53,X,d_hasOS,1) .
choose(s53,X,d_hasOS,1);choose(s53,X,d_hasOS,0):-s53_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s53_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s54_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s53_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s54_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s53_(X,"t*") .
s55_(X,"f"):-s54_(X,"t*") .
s55_(X,"t*"):-s54_(X,"f") .


s47_(X,"f");s50_(X,"f");s52_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"f") .
s1_(X,"f");s46_(X,"f"):-s0_(X,"f") .
s56_(X,"f"):-d_MigrationShape_(X,"f") .
s57_(X,"t*"):-s56_(X,"t*") .
bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*"):-s57_(X,"t*") .

s58_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
d_hasOS_(X,@new(s58,X,d_hasOS,1..1),"t"):-choose(s58,X,d_hasOS,1) .
choose(s58,X,d_hasOS,1);choose(s58,X,d_hasOS,0):-s58_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s58_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s59_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s58_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s59_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s58_(X,"t*") .


s60_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s60_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s61_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s60_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s61_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s60_(X,"t*") .


s62_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
s63_(X,"f"):-s62_(X,"t*") .
s63_(X,"t*"):-s62_(X,"f") .
d_hasOS_(X,@new(s63,X,d_hasOS,1..1),"t"):-choose(s63,X,d_hasOS,1) .
choose(s63,X,d_hasOS,1);choose(s63,X,d_hasOS,0):-s63_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s63_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s64_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s63_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s64_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s63_(X,"t*") .
s65_(X,"f"):-s64_(X,"t*") .
s65_(X,"t*"):-s64_(X,"f") .


s58_(X,"f");s60_(X,"f");s62_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*"):-s57_(X,"t*") .

s66_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
s67_(X,"f"):-s66_(X,"t*") .
s67_(X,"t*"):-s66_(X,"f") .
d_hasGarbage_(X,@new(s67,X,d_hasGarbage,1..1),"t"):-choose(s67,X,d_hasGarbage,1) .
choose(s67,X,d_hasGarbage,1);choose(s67,X,d_hasGarbage,0):-s67_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s67_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s68_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s67_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s68_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s67_(X,"t*") .


s69_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s69_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s70_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s69_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
0 {s70_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s69_(X,"t*") .


s71_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
s72_(X,"f"):-s71_(X,"t*") .
s72_(X,"t*"):-s71_(X,"f") .
d_hasGarbage_(X,@new(s72,X,d_hasGarbage,1..1),"t"):-choose(s72,X,d_hasGarbage,1) .
choose(s72,X,d_hasGarbage,1);choose(s72,X,d_hasGarbage,0):-s72_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s72_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s73_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s72_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s73_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s72_(X,"t*") .
s74_(X,"f"):-s73_(X,"t*") .
s74_(X,"t*"):-s73_(X,"f") .


s66_(X,"f");s69_(X,"f");s71_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e28_(X,"f");bnode_e05332184ca944c490ddc14841b4764e29_(X,"f"):-s57_(X,"f") .
s75_(X,"t*"):-s56_(X,"t*") .
s76_(X,"f"):-s75_(X,"t*") .
s76_(X,"t*"):-s75_(X,"f") .
s77_(X,"f"):-s76_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*"):-s77_(X,"t*") .

s78_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
d_hasApp_(X,@new(s78,X,d_hasApp,1..1),"t"):-choose(s78,X,d_hasApp,1) .
choose(s78,X,d_hasApp,1);choose(s78,X,d_hasApp,0):-s78_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s78_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s79_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s78_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s79_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s78_(X,"t*") .


s80_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s80_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s81_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s80_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s81_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s80_(X,"t*") .


s82_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
s83_(X,"f"):-s82_(X,"t*") .
s83_(X,"t*"):-s82_(X,"f") .
d_hasApp_(X,@new(s83,X,d_hasApp,1..1),"t"):-choose(s83,X,d_hasApp,1) .
choose(s83,X,d_hasApp,1);choose(s83,X,d_hasApp,0):-s83_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s83_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s84_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s83_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s84_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s83_(X,"t*") .
s85_(X,"f"):-s84_(X,"t*") .
s85_(X,"t*"):-s84_(X,"f") .


s78_(X,"f");s80_(X,"f");s82_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*"):-s77_(X,"t*") .

s86_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
d_hasOS_(X,@new(s86,X,d_hasOS,1..1),"t"):-choose(s86,X,d_hasOS,1) .
choose(s86,X,d_hasOS,1);choose(s86,X,d_hasOS,0):-s86_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s86_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s87_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s86_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s87_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s86_(X,"t*") .


s88_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s88_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s89_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s88_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s89_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s88_(X,"t*") .


s90_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
s91_(X,"f"):-s90_(X,"t*") .
s91_(X,"t*"):-s90_(X,"f") .
d_hasOS_(X,@new(s91,X,d_hasOS,1..1),"t"):-choose(s91,X,d_hasOS,1) .
choose(s91,X,d_hasOS,1);choose(s91,X,d_hasOS,0):-s91_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s91_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s92_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s91_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s92_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s91_(X,"t*") .
s93_(X,"f"):-s92_(X,"t*") .
s93_(X,"t*"):-s92_(X,"f") .


s86_(X,"f");s88_(X,"f");s90_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*"):-s77_(X,"t*") .

s94_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
d_hasApp_(X,@new(s94,X,d_hasApp,1..1),"t"):-choose(s94,X,d_hasApp,1) .
choose(s94,X,d_hasApp,1);choose(s94,X,d_hasApp,0):-s94_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s94_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s95_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s94_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s95_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s94_(X,"t*") .


s96_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s96_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s97_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s96_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s97_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s96_(X,"t*") .


s98_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
s99_(X,"f"):-s98_(X,"t*") .
s99_(X,"t*"):-s98_(X,"f") .
d_hasApp_(X,@new(s99,X,d_hasApp,1..1),"t"):-choose(s99,X,d_hasApp,1) .
choose(s99,X,d_hasApp,1);choose(s99,X,d_hasApp,0):-s99_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s99_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s100_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s99_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s100_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s99_(X,"t*") .
s101_(X,"f"):-s100_(X,"t*") .
s101_(X,"t*"):-s100_(X,"f") .


s94_(X,"f");s96_(X,"f");s98_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e24_(X,"f");bnode_e05332184ca944c490ddc14841b4764e23_(X,"f");bnode_e05332184ca944c490ddc14841b4764e25_(X,"f"):-s77_(X,"f") .
s102_(X,"f"):-s76_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*"):-s102_(X,"t*") .
bnode_e05332184ca944c490ddc14841b4764e32_(X,"f"):-s102_(X,"f") .

s103_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
s104_(X,"f"):-s103_(X,"t*") .
s104_(X,"t*"):-s103_(X,"f") .
d_hasOS_(X,@new(s104,X,d_hasOS,1..1),"t"):-choose(s104,X,d_hasOS,1) .
choose(s104,X,d_hasOS,1);choose(s104,X,d_hasOS,0):-s104_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s104_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s105_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s104_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s105_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s104_(X,"t*") .


s106_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s106_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s107_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s106_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s107_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s106_(X,"t*") .


s108_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
s109_(X,"f"):-s108_(X,"t*") .
s109_(X,"t*"):-s108_(X,"f") .
d_hasOS_(X,@new(s109,X,d_hasOS,1..1),"t"):-choose(s109,X,d_hasOS,1) .
choose(s109,X,d_hasOS,1);choose(s109,X,d_hasOS,0):-s109_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s109_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s110_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s109_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s110_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s109_(X,"t*") .
s111_(X,"f"):-s110_(X,"t*") .
s111_(X,"t*"):-s110_(X,"f") .


s103_(X,"f");s106_(X,"f");s108_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"f") .
s77_(X,"t*");s102_(X,"t*"):-s76_(X,"t*") .
s57_(X,"f");s75_(X,"f"):-s56_(X,"f") .
s112_(X,"f"):-d_MigrationShape_(X,"f") .
s113_(X,"t*"):-s112_(X,"t*") .
bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*"):-s113_(X,"t*") .

s114_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
d_hasApp_(X,@new(s114,X,d_hasApp,1..1),"t"):-choose(s114,X,d_hasApp,1) .
choose(s114,X,d_hasApp,1);choose(s114,X,d_hasApp,0):-s114_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s114_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s115_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s114_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s115_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s114_(X,"t*") .


s116_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s116_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s117_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s116_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s117_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s116_(X,"t*") .


s118_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"t*") .
s119_(X,"f"):-s118_(X,"t*") .
s119_(X,"t*"):-s118_(X,"f") .
d_hasApp_(X,@new(s119,X,d_hasApp,1..1),"t"):-choose(s119,X,d_hasApp,1) .
choose(s119,X,d_hasApp,1);choose(s119,X,d_hasApp,0):-s119_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s119_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s120_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s119_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s120_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s119_(X,"t*") .
s121_(X,"f"):-s120_(X,"t*") .
s121_(X,"t*"):-s120_(X,"f") .


s114_(X,"f");s116_(X,"f");s118_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e24_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*"):-s113_(X,"t*") .

s122_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
d_hasOS_(X,@new(s122,X,d_hasOS,1..1),"t"):-choose(s122,X,d_hasOS,1) .
choose(s122,X,d_hasOS,1);choose(s122,X,d_hasOS,0):-s122_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s122_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s123_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s122_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s123_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s122_(X,"t*") .


s124_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s124_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s125_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s124_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s125_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s124_(X,"t*") .


s126_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"t*") .
s127_(X,"f"):-s126_(X,"t*") .
s127_(X,"t*"):-s126_(X,"f") .
d_hasOS_(X,@new(s127,X,d_hasOS,1..1),"t"):-choose(s127,X,d_hasOS,1) .
choose(s127,X,d_hasOS,1);choose(s127,X,d_hasOS,0):-s127_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s127_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s128_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s127_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s128_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s127_(X,"t*") .
s129_(X,"f"):-s128_(X,"t*") .
s129_(X,"t*"):-s128_(X,"f") .


s122_(X,"f");s124_(X,"f");s126_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e23_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*"):-s113_(X,"t*") .

s130_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
d_hasApp_(X,@new(s130,X,d_hasApp,1..1),"t"):-choose(s130,X,d_hasApp,1) .
choose(s130,X,d_hasApp,1);choose(s130,X,d_hasApp,0):-s130_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s130_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s131_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s130_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s131_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s130_(X,"t*") .


s132_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s132_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s133_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s132_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
0 {s133_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s132_(X,"t*") .


s134_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"t*") .
s135_(X,"f"):-s134_(X,"t*") .
s135_(X,"t*"):-s134_(X,"f") .
d_hasApp_(X,@new(s135,X,d_hasApp,1..1),"t"):-choose(s135,X,d_hasApp,1) .
choose(s135,X,d_hasApp,1);choose(s135,X,d_hasApp,0):-s135_(X,"t*") .
0 {d_hasApp_(X,Y,"t"):const(Y)} 4:-s135_(X,"t*") .
(C-0) {d_hasApp_(X,Y,"f"):d_hasApp_(X,Y,"t*");s136_(Y,"f"):d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f")} (C-0):-s135_(X,"f"),#count {Y:d_hasApp_(X,Y,"t*")}=C,C>0 .
1 {s136_(Y,"t*"):d_hasApp_(X,Y,"t**")} 4:-s135_(X,"t*") .
s137_(X,"f"):-s136_(X,"t*") .
s137_(X,"t*"):-s136_(X,"f") .


s130_(X,"f");s132_(X,"f");s134_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e25_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e24_(X,"f");bnode_e05332184ca944c490ddc14841b4764e23_(X,"f");bnode_e05332184ca944c490ddc14841b4764e25_(X,"f"):-s113_(X,"f") .
s138_(X,"t*"):-s112_(X,"t*") .
s139_(X,"f"):-s138_(X,"t*") .
s139_(X,"t*"):-s138_(X,"f") .
s140_(X,"f"):-s139_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*"):-s140_(X,"t*") .
bnode_e05332184ca944c490ddc14841b4764e32_(X,"f"):-s140_(X,"f") .

s141_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
s142_(X,"f"):-s141_(X,"t*") .
s142_(X,"t*"):-s141_(X,"f") .
d_hasOS_(X,@new(s142,X,d_hasOS,1..1),"t"):-choose(s142,X,d_hasOS,1) .
choose(s142,X,d_hasOS,1);choose(s142,X,d_hasOS,0):-s142_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s142_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s143_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s142_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s143_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s142_(X,"t*") .


s144_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s144_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s145_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s144_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s145_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s144_(X,"t*") .


s146_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"t*") .
s147_(X,"f"):-s146_(X,"t*") .
s147_(X,"t*"):-s146_(X,"f") .
d_hasOS_(X,@new(s147,X,d_hasOS,1..1),"t"):-choose(s147,X,d_hasOS,1) .
choose(s147,X,d_hasOS,1);choose(s147,X,d_hasOS,0):-s147_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s147_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s148_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s147_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s148_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s147_(X,"t*") .
s149_(X,"f"):-s148_(X,"t*") .
s149_(X,"t*"):-s148_(X,"f") .


s141_(X,"f");s144_(X,"f");s146_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e32_(X,"f") .
s150_(X,"f"):-s139_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*"):-s150_(X,"t*") .

s151_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
d_hasOS_(X,@new(s151,X,d_hasOS,1..1),"t"):-choose(s151,X,d_hasOS,1) .
choose(s151,X,d_hasOS,1);choose(s151,X,d_hasOS,0):-s151_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s151_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s152_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s151_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s152_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s151_(X,"t*") .


s153_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s153_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s154_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s153_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
0 {s154_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s153_(X,"t*") .


s155_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"t*") .
s156_(X,"f"):-s155_(X,"t*") .
s156_(X,"t*"):-s155_(X,"f") .
d_hasOS_(X,@new(s156,X,d_hasOS,1..1),"t"):-choose(s156,X,d_hasOS,1) .
choose(s156,X,d_hasOS,1);choose(s156,X,d_hasOS,0):-s156_(X,"t*") .
0 {d_hasOS_(X,Y,"t"):const(Y)} 4:-s156_(X,"t*") .
(C-0) {d_hasOS_(X,Y,"f"):d_hasOS_(X,Y,"t*");s157_(Y,"f"):d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f")} (C-0):-s156_(X,"f"),#count {Y:d_hasOS_(X,Y,"t*")}=C,C>0 .
1 {s157_(Y,"t*"):d_hasOS_(X,Y,"t**")} 4:-s156_(X,"t*") .
s158_(X,"f"):-s157_(X,"t*") .
s158_(X,"t*"):-s157_(X,"f") .


s151_(X,"f");s153_(X,"f");s155_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e28_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*"):-s150_(X,"t*") .

s159_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
s160_(X,"f"):-s159_(X,"t*") .
s160_(X,"t*"):-s159_(X,"f") .
d_hasGarbage_(X,@new(s160,X,d_hasGarbage,1..1),"t"):-choose(s160,X,d_hasGarbage,1) .
choose(s160,X,d_hasGarbage,1);choose(s160,X,d_hasGarbage,0):-s160_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s160_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s161_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s160_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s161_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s160_(X,"t*") .


s162_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s162_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s163_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s162_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
0 {s163_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s162_(X,"t*") .


s164_(X,"t*"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"t*") .
s165_(X,"f"):-s164_(X,"t*") .
s165_(X,"t*"):-s164_(X,"f") .
d_hasGarbage_(X,@new(s165,X,d_hasGarbage,1..1),"t"):-choose(s165,X,d_hasGarbage,1) .
choose(s165,X,d_hasGarbage,1);choose(s165,X,d_hasGarbage,0):-s165_(X,"t*") .
0 {d_hasGarbage_(X,Y,"t"):const(Y)} 4:-s165_(X,"t*") .
(C-0) {d_hasGarbage_(X,Y,"f"):d_hasGarbage_(X,Y,"t*");s166_(Y,"f"):d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f")} (C-0):-s165_(X,"f"),#count {Y:d_hasGarbage_(X,Y,"t*")}=C,C>0 .
1 {s166_(Y,"t*"):d_hasGarbage_(X,Y,"t**")} 4:-s165_(X,"t*") .
s167_(X,"f"):-s166_(X,"t*") .
s167_(X,"t*"):-s166_(X,"f") .


s159_(X,"f");s162_(X,"f");s164_(X,"f"):-bnode_e05332184ca944c490ddc14841b4764e29_(X,"f") .
bnode_e05332184ca944c490ddc14841b4764e28_(X,"f");bnode_e05332184ca944c490ddc14841b4764e29_(X,"f"):-s150_(X,"f") .
s140_(X,"t*");s150_(X,"t*"):-s139_(X,"t*") .
s113_(X,"f");s138_(X,"f"):-s112_(X,"f") .
s0_(X,"t*");s56_(X,"t*");s112_(X,"t*"):-d_MigrationShape_(X,"t*") .

% Interpretation Rules

d_hasApp_(X,Y,"t**"):-d_hasApp_(X,Y,"t*"),not d_hasApp_(X,Y,"f") .
bnode_e05332184ca944c490ddc14841b4764e24_st_(X,Y,"t**"):-d_hasApp_(X,Y,"t**"),bnode_e05332184ca944c490ddc14841b4764e24_st_(X,Y,"t*"),not bnode_e05332184ca944c490ddc14841b4764e24_st_(X,Y,"f") .
d_hasOS_(X,Y,"t**"):-d_hasOS_(X,Y,"t*"),not d_hasOS_(X,Y,"f") .
bnode_e05332184ca944c490ddc14841b4764e23_st_(X,Y,"t**"):-d_hasOS_(X,Y,"t**"),bnode_e05332184ca944c490ddc14841b4764e23_st_(X,Y,"t*"),not bnode_e05332184ca944c490ddc14841b4764e23_st_(X,Y,"f") .
bnode_e05332184ca944c490ddc14841b4764e25_st_(X,Y,"t**"):-d_hasApp_(X,Y,"t**"),bnode_e05332184ca944c490ddc14841b4764e25_st_(X,Y,"t*"),not bnode_e05332184ca944c490ddc14841b4764e25_st_(X,Y,"f") .
bnode_e05332184ca944c490ddc14841b4764e28_st_(X,Y,"t**"):-d_hasOS_(X,Y,"t**"),bnode_e05332184ca944c490ddc14841b4764e28_st_(X,Y,"t*"),not bnode_e05332184ca944c490ddc14841b4764e28_st_(X,Y,"f") .
d_hasGarbage_(X,Y,"t**"):-d_hasGarbage_(X,Y,"t*"),not d_hasGarbage_(X,Y,"f") .
bnode_e05332184ca944c490ddc14841b4764e29_st_(X,Y,"t**"):-d_hasGarbage_(X,Y,"t**"),bnode_e05332184ca944c490ddc14841b4764e29_st_(X,Y,"t*"),not bnode_e05332184ca944c490ddc14841b4764e29_st_(X,Y,"f") .
bnode_e05332184ca944c490ddc14841b4764e32_st_(X,Y,"t**"):-d_hasOS_(X,Y,"t**"),bnode_e05332184ca944c490ddc14841b4764e32_st_(X,Y,"t*"),not bnode_e05332184ca944c490ddc14841b4764e32_st_(X,Y,"f") .

% Program Constraints

:-d_hasApp_(X,Y,"t"),d_hasApp_(X,Y,"f") .
:-s5_(X,"t*"),X!="d_AppA" .
:-s5_(X,"f"),X="d_AppA" .
:-s7_(X,"f") .
:-s11_(X,"f") .
:-d_hasOS_(X,Y,"t"),d_hasOS_(X,Y,"f") .
:-s13_(X,"t*"),X!="d_Linux" .
:-s13_(X,"f"),X="d_Linux" .
:-s15_(X,"f") .
:-s19_(X,"f") .
:-s21_(X,"t*"),X!="d_AppB" .
:-s21_(X,"f"),X="d_AppB" .
:-s23_(X,"f") .
:-s27_(X,"f") .
:-s30_(X,"t*"),X!="d_Windows" .
:-s30_(X,"f"),X="d_Windows" .
:-s32_(X,"f") .
:-s36_(X,"f") .
:-d_hasGarbage_(X,Y,"t"),d_hasGarbage_(X,Y,"f") .
:-s38_(X,"f") .
:-s41_(X,"f") .
:-s45_(X,"f") .
:-s49_(X,"f") .
:-s51_(X,"f") .
:-s55_(X,"f") .
:-s59_(X,"t*"),X!="d_Windows" .
:-s59_(X,"f"),X="d_Windows" .
:-s61_(X,"f") .
:-s65_(X,"f") .
:-s68_(X,"f") .
:-s70_(X,"f") .
:-s74_(X,"f") .
:-s79_(X,"t*"),X!="d_AppA" .
:-s79_(X,"f"),X="d_AppA" .
:-s81_(X,"f") .
:-s85_(X,"f") .
:-s87_(X,"t*"),X!="d_Linux" .
:-s87_(X,"f"),X="d_Linux" .
:-s89_(X,"f") .
:-s93_(X,"f") .
:-s95_(X,"t*"),X!="d_AppB" .
:-s95_(X,"f"),X="d_AppB" .
:-s97_(X,"f") .
:-s101_(X,"f") .
:-s105_(X,"f") .
:-s107_(X,"f") .
:-s111_(X,"f") .
:-s115_(X,"t*"),X!="d_AppA" .
:-s115_(X,"f"),X="d_AppA" .
:-s117_(X,"f") .
:-s121_(X,"f") .
:-s123_(X,"t*"),X!="d_Linux" .
:-s123_(X,"f"),X="d_Linux" .
:-s125_(X,"f") .
:-s129_(X,"f") .
:-s131_(X,"t*"),X!="d_AppB" .
:-s131_(X,"f"),X="d_AppB" .
:-s133_(X,"f") .
:-s137_(X,"f") .
:-s143_(X,"f") .
:-s145_(X,"f") .
:-s149_(X,"f") .
:-s152_(X,"t*"),X!="d_Windows" .
:-s152_(X,"f"),X="d_Windows" .
:-s154_(X,"f") .
:-s158_(X,"f") .
:-s161_(X,"f") .
:-s163_(X,"f") .
:-s167_(X,"f") .

% Change Set Rules

add(d_hasApp(X,Y)):-d_hasApp_(X,Y,"t**"),not d_hasApp(X,Y) .
del(d_hasApp(X,Y)):-d_hasApp_(X,Y,"f"),d_hasApp(X,Y) .
#minimize { 1@1,X,Y: d_hasApp_(X,Y,"t"), const(Y) } .
add(d_hasOS(X,Y)):-d_hasOS_(X,Y,"t**"),not d_hasOS(X,Y) .
del(d_hasOS(X,Y)):-d_hasOS_(X,Y,"f"),d_hasOS(X,Y) .
#minimize { 1@1,X,Y: d_hasOS_(X,Y,"t"), const(Y) } .
add(d_hasGarbage(X,Y)):-d_hasGarbage_(X,Y,"t**"),not d_hasGarbage(X,Y) .
del(d_hasGarbage(X,Y)):-d_hasGarbage_(X,Y,"f"),d_hasGarbage(X,Y) .
#minimize { 1@1,X,Y: d_hasGarbage_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 100@2,A: add(A); 1@2,D: del(D) } .
#minimize { 1@4,X,S: skipTarget(X,S) } .

% Repair Strategy Rules

#maximize { 1@3,X: add(d_hasOS(X,"d_Windows")) } .
#maximize { 1@3,X: add(d_hasOS(X,"d_Linux")) } .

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
