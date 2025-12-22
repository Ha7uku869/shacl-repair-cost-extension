
% Graph Data

d_Service("d_MyService") .
d_hasStatus("d_MyService","d_StatusError") .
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

targetNode("d_MyService",d_ServiceRepairShape) .

% Constants

const("d_StatusPremium") .
const("d_StatusError") .
const("d_StatusStandard") .
const("true") .

% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_ServiceRepairShape_("d_MyService","t*"):-actualTarget("d_MyService",d_ServiceRepairShape) .

% Annotation Rules

d_hasStatus_(X,Y,"t*"):-d_hasStatus(X,Y) .
d_hasStatus_(X,Y,"t*"):-d_hasStatus_(X,Y,"t") .
bnode_72c3b847f35c4376b655f065c382211022_st_(X,Y,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,_),d_hasStatus_(X,Y,"t*") .
bnode_72c3b847f35c4376b655f065c382211019_st_(X,Y,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,_),d_hasStatus_(X,Y,"t*") .
d_isCertified_(X,Y,"t*"):-d_isCertified(X,Y) .
d_isCertified_(X,Y,"t*"):-d_isCertified_(X,Y,"t") .
bnode_72c3b847f35c4376b655f065c382211026_st_(X,Y,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,_),d_isCertified_(X,Y,"t*") .
bnode_72c3b847f35c4376b655f065c382211025_st_(X,Y,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,_),d_hasStatus_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-d_ServiceRepairShape_(X,"f") .
s1_(X,"t*"):-s0_(X,"t*") .
s2_(X,"f"):-s1_(X,"t*") .
s2_(X,"t*"):-s1_(X,"f") .
s3_(X,"f"):-s2_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211022_(X,"t*"):-s3_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211022_(X,"f"):-s3_(X,"f") .

s4_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
d_hasStatus_(X,@new(s4,X,d_hasStatus,1..1),"t"):-choose(s4,X,d_hasStatus,1) .
choose(s4,X,d_hasStatus,1);choose(s4,X,d_hasStatus,0):-s4_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s4_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s5_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
d_hasStatus_(X,Y,"f"):-d_hasStatus_(X,Y,"t*"),d_hasStatus_(X,Y,"f") .
1 {s5_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s4_(X,"t*") .


% sh:minCount 0 for bnode_72c3b847f35c4376b655f065c382211022
s6_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s6_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s7_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s6_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s7_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s6_(X,"t*") .


% universal for bnode_72c3b847f35c4376b655f065c382211022
s8_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
s9_(X,"f"):-s8_(X,"t*") .
s9_(X,"t*"):-s8_(X,"f") .
d_hasStatus_(X,@new(s9,X,d_hasStatus,1..1),"t"):-choose(s9,X,d_hasStatus,1) .
choose(s9,X,d_hasStatus,1);choose(s9,X,d_hasStatus,0):-s9_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s9_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s10_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s9_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s10_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s9_(X,"t*") .
s11_(X,"f"):-s10_(X,"t*") .
s11_(X,"t*"):-s10_(X,"f") .


s4_(X,"f");s6_(X,"f");s8_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"f") .
s12_(X,"f"):-s2_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211018_(X,"f"):-s12_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211018_(X,"t*"):-s12_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211019_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211018_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211019_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211018_(X,"f") .

s13_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
d_hasStatus_(X,@new(s13,X,d_hasStatus,1..1),"t"):-choose(s13,X,d_hasStatus,1) .
choose(s13,X,d_hasStatus,1);choose(s13,X,d_hasStatus,0):-s13_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s13_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s14_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s13_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s14_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s13_(X,"t*") .


% sh:minCount 0 for bnode_72c3b847f35c4376b655f065c382211019
s15_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s15_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s16_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s15_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s16_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s15_(X,"t*") .


% universal for bnode_72c3b847f35c4376b655f065c382211019
s17_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
s18_(X,"f"):-s17_(X,"t*") .
s18_(X,"t*"):-s17_(X,"f") .
d_hasStatus_(X,@new(s18,X,d_hasStatus,1..1),"t"):-choose(s18,X,d_hasStatus,1) .
choose(s18,X,d_hasStatus,1);choose(s18,X,d_hasStatus,0):-s18_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s18_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s19_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s18_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s19_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s18_(X,"t*") .
s20_(X,"f"):-s19_(X,"t*") .
s20_(X,"t*"):-s19_(X,"f") .


s13_(X,"f");s15_(X,"f");s17_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"f") .
s3_(X,"t*");s12_(X,"t*"):-s2_(X,"t*") .
s21_(X,"t*"):-s0_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211026_(X,"t*"):-s21_(X,"t*") .

s22_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
d_isCertified_(X,@new(s22,X,d_isCertified,1..1),"t"):-choose(s22,X,d_isCertified,1) .
choose(s22,X,d_isCertified,1);choose(s22,X,d_isCertified,0):-s22_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s22_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s23_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s22_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
d_isCertified_(X,Y,"f"):-d_isCertified_(X,Y,"t*"),d_isCertified_(X,Y,"f") .
1 {s23_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s22_(X,"t*") .


% sh:minCount 0 for bnode_72c3b847f35c4376b655f065c382211026
s24_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s24_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s25_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s24_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
0 {s25_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s24_(X,"t*") .


% universal for bnode_72c3b847f35c4376b655f065c382211026
s26_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
s27_(X,"f"):-s26_(X,"t*") .
s27_(X,"t*"):-s26_(X,"f") .
d_isCertified_(X,@new(s27,X,d_isCertified,1..1),"t"):-choose(s27,X,d_isCertified,1) .
choose(s27,X,d_isCertified,1);choose(s27,X,d_isCertified,0):-s27_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s27_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s28_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s27_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
1 {s28_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s27_(X,"t*") .
s29_(X,"f"):-s28_(X,"t*") .
s29_(X,"t*"):-s28_(X,"f") .


s22_(X,"f");s24_(X,"f");s26_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211025_(X,"t*"):-s21_(X,"t*") .

s30_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
d_hasStatus_(X,@new(s30,X,d_hasStatus,1..1),"t"):-choose(s30,X,d_hasStatus,1) .
choose(s30,X,d_hasStatus,1);choose(s30,X,d_hasStatus,0):-s30_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s30_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s31_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s30_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s31_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s30_(X,"t*") .


% sh:minCount 0 for bnode_72c3b847f35c4376b655f065c382211025
s32_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s32_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s33_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s32_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s33_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s32_(X,"t*") .


% universal for bnode_72c3b847f35c4376b655f065c382211025
s34_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
s35_(X,"f"):-s34_(X,"t*") .
s35_(X,"t*"):-s34_(X,"f") .
d_hasStatus_(X,@new(s35,X,d_hasStatus,1..1),"t"):-choose(s35,X,d_hasStatus,1) .
choose(s35,X,d_hasStatus,1);choose(s35,X,d_hasStatus,0):-s35_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s35_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s36_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s35_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s36_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s35_(X,"t*") .
s37_(X,"f"):-s36_(X,"t*") .
s37_(X,"t*"):-s36_(X,"f") .


s30_(X,"f");s32_(X,"f");s34_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211026_(X,"f");bnode_72c3b847f35c4376b655f065c382211025_(X,"f"):-s21_(X,"f") .
s1_(X,"f");s21_(X,"f"):-s0_(X,"f") .
s38_(X,"f"):-d_ServiceRepairShape_(X,"f") .
s39_(X,"t*"):-s38_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211018_(X,"f"):-s39_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211018_(X,"t*"):-s39_(X,"f") .

s40_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
d_hasStatus_(X,@new(s40,X,d_hasStatus,1..1),"t"):-choose(s40,X,d_hasStatus,1) .
choose(s40,X,d_hasStatus,1);choose(s40,X,d_hasStatus,0):-s40_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s40_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s41_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s40_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s41_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s40_(X,"t*") .


s42_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s42_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s43_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s42_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s43_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s42_(X,"t*") .


s44_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
s45_(X,"f"):-s44_(X,"t*") .
s45_(X,"t*"):-s44_(X,"f") .
d_hasStatus_(X,@new(s45,X,d_hasStatus,1..1),"t"):-choose(s45,X,d_hasStatus,1) .
choose(s45,X,d_hasStatus,1);choose(s45,X,d_hasStatus,0):-s45_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s45_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s46_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s45_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s46_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s45_(X,"t*") .
s47_(X,"f"):-s46_(X,"t*") .
s47_(X,"t*"):-s46_(X,"f") .


s40_(X,"f");s42_(X,"f");s44_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"f") .
s48_(X,"t*"):-s38_(X,"t*") .
s49_(X,"f"):-s48_(X,"t*") .
s49_(X,"t*"):-s48_(X,"f") .
s50_(X,"f"):-s49_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211022_(X,"t*"):-s50_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211022_(X,"f"):-s50_(X,"f") .

s51_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
d_hasStatus_(X,@new(s51,X,d_hasStatus,1..1),"t"):-choose(s51,X,d_hasStatus,1) .
choose(s51,X,d_hasStatus,1);choose(s51,X,d_hasStatus,0):-s51_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s51_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s52_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s51_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s52_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s51_(X,"t*") .


s53_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s53_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s54_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s53_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s54_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s53_(X,"t*") .


s55_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
s56_(X,"f"):-s55_(X,"t*") .
s56_(X,"t*"):-s55_(X,"f") .
d_hasStatus_(X,@new(s56,X,d_hasStatus,1..1),"t"):-choose(s56,X,d_hasStatus,1) .
choose(s56,X,d_hasStatus,1);choose(s56,X,d_hasStatus,0):-s56_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s56_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s57_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s56_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s57_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s56_(X,"t*") .
s58_(X,"f"):-s57_(X,"t*") .
s58_(X,"t*"):-s57_(X,"f") .


s51_(X,"f");s53_(X,"f");s55_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"f") .
s59_(X,"f"):-s49_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211026_(X,"t*"):-s59_(X,"t*") .

s60_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
d_isCertified_(X,@new(s60,X,d_isCertified,1..1),"t"):-choose(s60,X,d_isCertified,1) .
choose(s60,X,d_isCertified,1);choose(s60,X,d_isCertified,0):-s60_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s60_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s61_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s60_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
1 {s61_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s60_(X,"t*") .


s62_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s62_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s63_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s62_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
0 {s63_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s62_(X,"t*") .


s64_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
s65_(X,"f"):-s64_(X,"t*") .
s65_(X,"t*"):-s64_(X,"f") .
d_isCertified_(X,@new(s65,X,d_isCertified,1..1),"t"):-choose(s65,X,d_isCertified,1) .
choose(s65,X,d_isCertified,1);choose(s65,X,d_isCertified,0):-s65_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s65_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s66_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s65_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
1 {s66_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s65_(X,"t*") .
s67_(X,"f"):-s66_(X,"t*") .
s67_(X,"t*"):-s66_(X,"f") .


s60_(X,"f");s62_(X,"f");s64_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211025_(X,"t*"):-s59_(X,"t*") .

s68_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
d_hasStatus_(X,@new(s68,X,d_hasStatus,1..1),"t"):-choose(s68,X,d_hasStatus,1) .
choose(s68,X,d_hasStatus,1);choose(s68,X,d_hasStatus,0):-s68_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s68_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s69_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s68_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s69_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s68_(X,"t*") .


s70_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s70_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s71_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s70_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s71_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s70_(X,"t*") .


s72_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
s73_(X,"f"):-s72_(X,"t*") .
s73_(X,"t*"):-s72_(X,"f") .
d_hasStatus_(X,@new(s73,X,d_hasStatus,1..1),"t"):-choose(s73,X,d_hasStatus,1) .
choose(s73,X,d_hasStatus,1);choose(s73,X,d_hasStatus,0):-s73_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s73_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s74_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s73_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s74_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s73_(X,"t*") .
s75_(X,"f"):-s74_(X,"t*") .
s75_(X,"t*"):-s74_(X,"f") .


s68_(X,"f");s70_(X,"f");s72_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211026_(X,"f");bnode_72c3b847f35c4376b655f065c382211025_(X,"f"):-s59_(X,"f") .
s50_(X,"t*");s59_(X,"t*"):-s49_(X,"t*") .
s39_(X,"f");s48_(X,"f"):-s38_(X,"f") .
s76_(X,"f"):-d_ServiceRepairShape_(X,"f") .
s77_(X,"t*"):-s76_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211022_(X,"t*"):-s77_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211022_(X,"f"):-s77_(X,"f") .

s78_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
d_hasStatus_(X,@new(s78,X,d_hasStatus,1..1),"t"):-choose(s78,X,d_hasStatus,1) .
choose(s78,X,d_hasStatus,1);choose(s78,X,d_hasStatus,0):-s78_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s78_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s79_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s78_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s79_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s78_(X,"t*") .


s80_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s80_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s81_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s80_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s81_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s80_(X,"t*") .


s82_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"t*") .
s83_(X,"f"):-s82_(X,"t*") .
s83_(X,"t*"):-s82_(X,"f") .
d_hasStatus_(X,@new(s83,X,d_hasStatus,1..1),"t"):-choose(s83,X,d_hasStatus,1) .
choose(s83,X,d_hasStatus,1);choose(s83,X,d_hasStatus,0):-s83_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s83_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s84_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s83_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s84_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s83_(X,"t*") .
s85_(X,"f"):-s84_(X,"t*") .
s85_(X,"t*"):-s84_(X,"f") .


s78_(X,"f");s80_(X,"f");s82_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211022_(X,"f") .
s86_(X,"t*"):-s76_(X,"t*") .
s87_(X,"f"):-s86_(X,"t*") .
s87_(X,"t*"):-s86_(X,"f") .
s88_(X,"f"):-s87_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211018_(X,"f"):-s88_(X,"t*") .
bnode_72c3b847f35c4376b655f065c382211018_(X,"t*"):-s88_(X,"f") .

s89_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
d_hasStatus_(X,@new(s89,X,d_hasStatus,1..1),"t"):-choose(s89,X,d_hasStatus,1) .
choose(s89,X,d_hasStatus,1);choose(s89,X,d_hasStatus,0):-s89_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s89_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s90_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s89_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s90_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s89_(X,"t*") .


s91_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s91_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s92_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s91_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s92_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s91_(X,"t*") .


s93_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"t*") .
s94_(X,"f"):-s93_(X,"t*") .
s94_(X,"t*"):-s93_(X,"f") .
d_hasStatus_(X,@new(s94,X,d_hasStatus,1..1),"t"):-choose(s94,X,d_hasStatus,1) .
choose(s94,X,d_hasStatus,1);choose(s94,X,d_hasStatus,0):-s94_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s94_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s95_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s94_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s95_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s94_(X,"t*") .
s96_(X,"f"):-s95_(X,"t*") .
s96_(X,"t*"):-s95_(X,"f") .


s89_(X,"f");s91_(X,"f");s93_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211019_(X,"f") .
s97_(X,"f"):-s87_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211026_(X,"t*"):-s97_(X,"t*") .

s98_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
d_isCertified_(X,@new(s98,X,d_isCertified,1..1),"t"):-choose(s98,X,d_isCertified,1) .
choose(s98,X,d_isCertified,1);choose(s98,X,d_isCertified,0):-s98_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s98_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s99_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s98_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
1 {s99_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s98_(X,"t*") .


s100_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s100_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s101_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s100_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
0 {s101_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s100_(X,"t*") .


s102_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"t*") .
s103_(X,"f"):-s102_(X,"t*") .
s103_(X,"t*"):-s102_(X,"f") .
d_isCertified_(X,@new(s103,X,d_isCertified,1..1),"t"):-choose(s103,X,d_isCertified,1) .
choose(s103,X,d_isCertified,1);choose(s103,X,d_isCertified,0):-s103_(X,"t*") .
0 {d_isCertified_(X,Y,"t"):const(Y)} 4:-s103_(X,"t*") .
(C-0) {d_isCertified_(X,Y,"f"):d_isCertified_(X,Y,"t*");s104_(Y,"f"):d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f")} (C-0):-s103_(X,"f"),#count {Y:d_isCertified_(X,Y,"t*")}=C,C>0 .
1 {s104_(Y,"t*"):d_isCertified_(X,Y,"t**")} 4:-s103_(X,"t*") .
s105_(X,"f"):-s104_(X,"t*") .
s105_(X,"t*"):-s104_(X,"f") .


s98_(X,"f");s100_(X,"f");s102_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211026_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211025_(X,"t*"):-s97_(X,"t*") .

s106_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
d_hasStatus_(X,@new(s106,X,d_hasStatus,1..1),"t"):-choose(s106,X,d_hasStatus,1) .
choose(s106,X,d_hasStatus,1);choose(s106,X,d_hasStatus,0):-s106_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s106_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s107_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s106_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s107_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s106_(X,"t*") .


s108_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s108_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s109_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s108_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s109_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s108_(X,"t*") .


s110_(X,"t*"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"t*") .
s111_(X,"f"):-s110_(X,"t*") .
s111_(X,"t*"):-s110_(X,"f") .
d_hasStatus_(X,@new(s111,X,d_hasStatus,1..1),"t"):-choose(s111,X,d_hasStatus,1) .
choose(s111,X,d_hasStatus,1);choose(s111,X,d_hasStatus,0):-s111_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 4:-s111_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s112_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s111_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s112_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 4:-s111_(X,"t*") .
s113_(X,"f"):-s112_(X,"t*") .
s113_(X,"t*"):-s112_(X,"f") .


s106_(X,"f");s108_(X,"f");s110_(X,"f"):-bnode_72c3b847f35c4376b655f065c382211025_(X,"f") .
bnode_72c3b847f35c4376b655f065c382211026_(X,"f");bnode_72c3b847f35c4376b655f065c382211025_(X,"f"):-s97_(X,"f") .
s88_(X,"t*");s97_(X,"t*"):-s87_(X,"t*") .
s77_(X,"f");s86_(X,"f"):-s76_(X,"f") .
s0_(X,"t*");s38_(X,"t*");s76_(X,"t*"):-d_ServiceRepairShape_(X,"t*") .

% Interpretation Rules

d_hasStatus_(X,Y,"t**"):-d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f") .
bnode_72c3b847f35c4376b655f065c382211022_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_72c3b847f35c4376b655f065c382211022_st_(X,Y,"t*"),not bnode_72c3b847f35c4376b655f065c382211022_st_(X,Y,"f") .
bnode_72c3b847f35c4376b655f065c382211019_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_72c3b847f35c4376b655f065c382211019_st_(X,Y,"t*"),not bnode_72c3b847f35c4376b655f065c382211019_st_(X,Y,"f") .
d_isCertified_(X,Y,"t**"):-d_isCertified_(X,Y,"t*"),not d_isCertified_(X,Y,"f") .
bnode_72c3b847f35c4376b655f065c382211026_st_(X,Y,"t**"):-d_isCertified_(X,Y,"t**"),bnode_72c3b847f35c4376b655f065c382211026_st_(X,Y,"t*"),not bnode_72c3b847f35c4376b655f065c382211026_st_(X,Y,"f") .
bnode_72c3b847f35c4376b655f065c382211025_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_72c3b847f35c4376b655f065c382211025_st_(X,Y,"t*"),not bnode_72c3b847f35c4376b655f065c382211025_st_(X,Y,"f") .

% Program Constraints

:-d_hasStatus_(X,Y,"t"),d_hasStatus_(X,Y,"f") .
:-s5_(X,"t*"),X!="d_StatusStandard" .
:-s5_(X,"f"),X="d_StatusStandard" .
:-s7_(X,"f") .
:-s11_(X,"f") .
:-s14_(X,"t*"),X!="d_StatusError" .
:-s14_(X,"f"),X="d_StatusError" .
:-s16_(X,"f") .
:-s20_(X,"f") .
:-d_isCertified_(X,Y,"t"),d_isCertified_(X,Y,"f") .
:-s23_(X,"t*"),X!="true" .
:-s23_(X,"f"),X="true" .
:-s25_(X,"f") .
:-s29_(X,"f") .
:-s31_(X,"t*"),X!="d_StatusPremium" .
:-s31_(X,"f"),X="d_StatusPremium" .
:-s33_(X,"f") .
:-s37_(X,"f") .
:-s41_(X,"t*"),X!="d_StatusError" .
:-s41_(X,"f"),X="d_StatusError" .
:-s43_(X,"f") .
:-s47_(X,"f") .
:-s52_(X,"t*"),X!="d_StatusStandard" .
:-s52_(X,"f"),X="d_StatusStandard" .
:-s54_(X,"f") .
:-s58_(X,"f") .
:-s61_(X,"t*"),X!="true" .
:-s61_(X,"f"),X="true" .
:-s63_(X,"f") .
:-s67_(X,"f") .
:-s69_(X,"t*"),X!="d_StatusPremium" .
:-s69_(X,"f"),X="d_StatusPremium" .
:-s71_(X,"f") .
:-s75_(X,"f") .
:-s79_(X,"t*"),X!="d_StatusStandard" .
:-s79_(X,"f"),X="d_StatusStandard" .
:-s81_(X,"f") .
:-s85_(X,"f") .
:-s90_(X,"t*"),X!="d_StatusError" .
:-s90_(X,"f"),X="d_StatusError" .
:-s92_(X,"f") .
:-s96_(X,"f") .
:-s99_(X,"t*"),X!="true" .
:-s99_(X,"f"),X="true" .
:-s101_(X,"f") .
:-s105_(X,"f") .
:-s107_(X,"t*"),X!="d_StatusPremium" .
:-s107_(X,"f"),X="d_StatusPremium" .
:-s109_(X,"f") .
:-s113_(X,"f") .

% Change Set Rules

add(d_hasStatus(X,Y)):-d_hasStatus_(X,Y,"t**"),not d_hasStatus(X,Y) .
del(d_hasStatus(X,Y)):-d_hasStatus_(X,Y,"f"),d_hasStatus(X,Y) .
#minimize { 1@1,X,Y: d_hasStatus_(X,Y,"t"), const(Y) } .
add(d_isCertified(X,Y)):-d_isCertified_(X,Y,"t**"),not d_isCertified(X,Y) .
del(d_isCertified(X,Y)):-d_isCertified_(X,Y,"f"),d_isCertified(X,Y) .
#minimize { 1@1,X,Y: d_isCertified_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 100@2,A: add(A); 100@2,D: del(D) } .
#minimize { 1@4,X,S: skipTarget(X,S) } .

% Repair Strategy Rules

#maximize { 1@3,X: add(d_hasStatus(X,"d_StatusPremium")) } .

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
