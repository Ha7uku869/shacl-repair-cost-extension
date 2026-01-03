
% Graph Data

sh_NodeShape("ex_APGARObservationShape") .
sh_property("ex_APGARObservationShape","ex_APGARObservationShape-related") .
sh_targetNode("ex_APGARObservationShape","ex_Observation1") .
sh_path("ex_APGARObservationShape-related","ex_related") .
sh_qualifiedMaxCount("ex_APGARObservationShape-related","3") .
xsd_integer("3") .
sh_qualifiedMinCount("ex_APGARObservationShape-related","3") .
sh_qualifiedValueShape("ex_APGARObservationShape-related","bnode_74aa001dde2041f3974401e8673c33cc1875") .
sh_property("bnode_74aa001dde2041f3974401e8673c33cc1875","bnode_74aa001dde2041f3974401e8673c33cc1876") .
sh_path("bnode_74aa001dde2041f3974401e8673c33cc1876","ex_related_target") .
sh_node("bnode_74aa001dde2041f3974401e8673c33cc1876","bnode_74aa001dde2041f3974401e8673c33cc1877") .
sh_property("bnode_74aa001dde2041f3974401e8673c33cc1877","bnode_74aa001dde2041f3974401e8673c33cc1878") .
sh_path("bnode_74aa001dde2041f3974401e8673c33cc1878","ex_reference") .
sh_hasValue("bnode_74aa001dde2041f3974401e8673c33cc1878","ex_something") .
ex_Observation("ex_Observation1") .
ex_related("ex_Observation1","bnode_74aa001dde2041f3974401e8673c33cc1879") .
ex_related_target("bnode_74aa001dde2041f3974401e8673c33cc1879","bnode_74aa001dde2041f3974401e8673c33cc1880") .
ex_reference("bnode_74aa001dde2041f3974401e8673c33cc1880","ex_something") .
ex_related_type("bnode_74aa001dde2041f3974401e8673c33cc1879","has-component") .
ex_code("has-component") .
ex_related("ex_Observation1","bnode_74aa001dde2041f3974401e8673c33cc1881") .
ex_related_target("bnode_74aa001dde2041f3974401e8673c33cc1881","bnode_74aa001dde2041f3974401e8673c33cc1882") .
ex_reference("bnode_74aa001dde2041f3974401e8673c33cc1882","ex_something") .
ex_related_type("bnode_74aa001dde2041f3974401e8673c33cc1881","has-component") .
ex_related("ex_Observation1","bnode_74aa001dde2041f3974401e8673c33cc1883") .
ex_related_target("bnode_74aa001dde2041f3974401e8673c33cc1883","bnode_74aa001dde2041f3974401e8673c33cc1884") .
ex_reference("bnode_74aa001dde2041f3974401e8673c33cc1884","ex_unrelated") .
ex_related_type("bnode_74aa001dde2041f3974401e8673c33cc1883","has-component") .
sh_nodeShape("ex_Observation1","ex_APGARObservationShape") .
mf_Manifest("http://repairs.shacl.org") .
mf_entries("http://repairs.shacl.org","bnode_74aa001dde2041f3974401e8673c33cc1885") .
rdf_first("bnode_74aa001dde2041f3974401e8673c33cc1885","http://repairs.shacl.org/qualifiedValueShape-001") .
rdf_rest("bnode_74aa001dde2041f3974401e8673c33cc1885","rdf_nil") .
sht_Validate("http://repairs.shacl.org/qualifiedValueShape-001") .
rdfs_label("http://repairs.shacl.org/qualifiedValueShape-001","Test of sh:qualifiedValueShape at property shape 001") .
xsd_string("Test of sh:qualifiedValueShape at property shape 001") .
mf_action("http://repairs.shacl.org/qualifiedValueShape-001","bnode_74aa001dde2041f3974401e8673c33cc1886") .
sht_dataGraph("bnode_74aa001dde2041f3974401e8673c33cc1886","http://repairs.shacl.org") .
sht_shapesGraph("bnode_74aa001dde2041f3974401e8673c33cc1886","http://repairs.shacl.org") .
mf_result("http://repairs.shacl.org/qualifiedValueShape-001","bnode_74aa001dde2041f3974401e8673c33cc1887") .
sh_ValidationReport("bnode_74aa001dde2041f3974401e8673c33cc1887") .
sh_conforms("bnode_74aa001dde2041f3974401e8673c33cc1887","false") .
xsd_boolean("false") .
sh_result("bnode_74aa001dde2041f3974401e8673c33cc1887","bnode_74aa001dde2041f3974401e8673c33cc1888") .
sh_ValidationResult("bnode_74aa001dde2041f3974401e8673c33cc1888") .
sh_focusNode("bnode_74aa001dde2041f3974401e8673c33cc1888","ex_Observation1") .
sh_resultPath("bnode_74aa001dde2041f3974401e8673c33cc1888","ex_related") .
sh_resultSeverity("bnode_74aa001dde2041f3974401e8673c33cc1888","sh_Violation") .
sh_sourceConstraintComponent("bnode_74aa001dde2041f3974401e8673c33cc1888","sh_QualifiedMinCountConstraintComponent") .
sh_sourceShape("bnode_74aa001dde2041f3974401e8673c33cc1888","ex_APGARObservationShape-related") .
mf_status("http://repairs.shacl.org/qualifiedValueShape-001","sht_approved") .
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

targetNode("ex_Observation1",ex_APGARObservationShape) .

% Constants

const("ex_something") .

% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
ex_APGARObservationShape_("ex_Observation1","t*"):-actualTarget("ex_Observation1",ex_APGARObservationShape) .

% Annotation Rules

ex_related_(X,Y,"t*"):-ex_related(X,Y) .
ex_related_(X,Y,"t*"):-ex_related_(X,Y,"t") .
ex_APGARObservationShape__related_st_(X,Y,"t*"):-ex_APGARObservationShape__related_(X,_),ex_related_(X,Y,"t*") .
ex_related_target_(X,Y,"t*"):-ex_related_target(X,Y) .
ex_related_target_(X,Y,"t*"):-ex_related_target_(X,Y,"t") .
bnode_74aa001dde2041f3974401e8673c33cc1890_st_(X,Y,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1890_(X,_),ex_related_target_(X,Y,"t*") .
ex_reference_(X,Y,"t*"):-ex_reference(X,Y) .
ex_reference_(X,Y,"t*"):-ex_reference_(X,Y,"t") .
bnode_74aa001dde2041f3974401e8673c33cc1892_st_(X,Y,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,_),ex_reference_(X,Y,"t*") .

% Repair Rules

s0_(X,"t*"):-ex_APGARObservationShape_(X,"t*") .
ex_APGARObservationShape__related_(X,"t*"):-s0_(X,"t*") .
ex_APGARObservationShape__related_(X,"f"):-s0_(X,"f") .

% sh:qualifiedMaxCount 3 for ex_APGARObservationShape__related
s1_(X,"t*"):-ex_APGARObservationShape__related_(X,"t*") .
s2_(X,"f"):-s1_(X,"t*") .
s2_(X,"t*"):-s1_(X,"f") .
ex_related_(X,@new(s2,X,ex_related,1..1),"t"):-choose(s2,X,ex_related,1) .
ex_related_(X,@new(s2,X,ex_related,1..2),"t"):-choose(s2,X,ex_related,2) .
ex_related_(X,@new(s2,X,ex_related,1..3),"t"):-choose(s2,X,ex_related,3) .
ex_related_(X,@new(s2,X,ex_related,1..4),"t"):-choose(s2,X,ex_related,4) .
choose(s2,X,ex_related,4);choose(s2,X,ex_related,3);choose(s2,X,ex_related,2);choose(s2,X,ex_related,1);choose(s2,X,ex_related,0):-s2_(X,"t*") .
0 {ex_related_(X,Y,"t"):const(Y)} 1:-s2_(X,"t*") .
(C-3) {ex_related_(X,Y,"f"):ex_related_(X,Y,"t*");s3_(Y,"f"):ex_related_(X,Y,"t*"),not ex_related_(X,Y,"f")} (C-3):-s2_(X,"f"),#count {Y:ex_related_(X,Y,"t*")}=C,C>3 .
ex_related_(X,Y,"f"):-ex_related_(X,Y,"t*"),ex_related_(X,Y,"f") .
4 {s3_(Y,"t*"):ex_related_(X,Y,"t**")} 4:-s2_(X,"t*") .

bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"t*"):-s3_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"f"):-s3_(X,"f") .

% sh:minCount 0 for bnode_74aa001dde2041f3974401e8673c33cc1890
s4_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"t*") .
0 {ex_related_target_(X,Y,"t"):const(Y)} 1:-s4_(X,"t*") .
(C-0) {ex_related_target_(X,Y,"f"):ex_related_target_(X,Y,"t*");s5_(Y,"f"):ex_related_target_(X,Y,"t*"),not ex_related_target_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:ex_related_target_(X,Y,"t*")}=C,C>0 .
ex_related_target_(X,Y,"f"):-ex_related_target_(X,Y,"t*"),ex_related_target_(X,Y,"f") .
0 {s5_(Y,"t*"):ex_related_target_(X,Y,"t**")} 1:-s4_(X,"t*") .

bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*"):-s5_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"f"):-s5_(X,"f") .

s6_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
ex_reference_(X,@new(s6,X,ex_reference,1..1),"t"):-choose(s6,X,ex_reference,1) .
choose(s6,X,ex_reference,1);choose(s6,X,ex_reference,0):-s6_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s6_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s7_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s6_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
ex_reference_(X,Y,"f"):-ex_reference_(X,Y,"t*"),ex_reference_(X,Y,"f") .
1 {s7_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s6_(X,"t*") .


% sh:minCount 0 for bnode_74aa001dde2041f3974401e8673c33cc1892
s8_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s8_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s9_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s8_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
0 {s9_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s8_(X,"t*") .


% universal for bnode_74aa001dde2041f3974401e8673c33cc1892
s10_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
s11_(X,"f"):-s10_(X,"t*") .
s11_(X,"t*"):-s10_(X,"f") .
ex_reference_(X,@new(s11,X,ex_reference,1..1),"t"):-choose(s11,X,ex_reference,1) .
choose(s11,X,ex_reference,1);choose(s11,X,ex_reference,0):-s11_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s11_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s12_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s11_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
1 {s12_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s11_(X,"t*") .
s13_(X,"f"):-s12_(X,"t*") .
s13_(X,"t*"):-s12_(X,"f") .


s6_(X,"f");s8_(X,"f");s10_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"f") .

% universal for bnode_74aa001dde2041f3974401e8673c33cc1890
s14_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"t*") .
s15_(X,"f"):-s14_(X,"t*") .
s15_(X,"t*"):-s14_(X,"f") .
ex_related_target_(X,@new(s15,X,ex_related_target,1..1),"t"):-choose(s15,X,ex_related_target,1) .
choose(s15,X,ex_related_target,1);choose(s15,X,ex_related_target,0):-s15_(X,"t*") .
0 {ex_related_target_(X,Y,"t"):const(Y)} 1:-s15_(X,"t*") .
(C-0) {ex_related_target_(X,Y,"f"):ex_related_target_(X,Y,"t*");s16_(Y,"f"):ex_related_target_(X,Y,"t*"),not ex_related_target_(X,Y,"f")} (C-0):-s15_(X,"f"),#count {Y:ex_related_target_(X,Y,"t*")}=C,C>0 .
1 {s16_(Y,"t*"):ex_related_target_(X,Y,"t**")} 1:-s15_(X,"t*") .
s17_(X,"f"):-s16_(X,"t*") .
s17_(X,"t*"):-s16_(X,"f") .

bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*"):-s17_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"f"):-s17_(X,"f") .

s18_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
ex_reference_(X,@new(s18,X,ex_reference,1..1),"t"):-choose(s18,X,ex_reference,1) .
choose(s18,X,ex_reference,1);choose(s18,X,ex_reference,0):-s18_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s18_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s19_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s18_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
1 {s19_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s18_(X,"t*") .


s20_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s20_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s21_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s20_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
0 {s21_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s20_(X,"t*") .


s22_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
s23_(X,"f"):-s22_(X,"t*") .
s23_(X,"t*"):-s22_(X,"f") .
ex_reference_(X,@new(s23,X,ex_reference,1..1),"t"):-choose(s23,X,ex_reference,1) .
choose(s23,X,ex_reference,1);choose(s23,X,ex_reference,0):-s23_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s23_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s24_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s23_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
1 {s24_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s23_(X,"t*") .
s25_(X,"f"):-s24_(X,"t*") .
s25_(X,"t*"):-s24_(X,"f") .


s18_(X,"f");s20_(X,"f");s22_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"f") .

s4_(X,"f");s14_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"f") .

% sh:minCount 0 for ex_APGARObservationShape__related
s26_(X,"t*"):-ex_APGARObservationShape__related_(X,"t*") .
0 {ex_related_(X,Y,"t"):const(Y)} 1:-s26_(X,"t*") .
(C-0) {ex_related_(X,Y,"f"):ex_related_(X,Y,"t*");s27_(Y,"f"):ex_related_(X,Y,"t*"),not ex_related_(X,Y,"f")} (C-0):-s26_(X,"f"),#count {Y:ex_related_(X,Y,"t*")}=C,C>0 .
0 {s27_(Y,"t*"):ex_related_(X,Y,"t**")} 1:-s26_(X,"t*") .


% universal for ex_APGARObservationShape__related
s28_(X,"t*"):-ex_APGARObservationShape__related_(X,"t*") .
s29_(X,"f"):-s28_(X,"t*") .
s29_(X,"t*"):-s28_(X,"f") .
ex_related_(X,@new(s29,X,ex_related,1..1),"t"):-choose(s29,X,ex_related,1) .
choose(s29,X,ex_related,1);choose(s29,X,ex_related,0):-s29_(X,"t*") .
0 {ex_related_(X,Y,"t"):const(Y)} 1:-s29_(X,"t*") .
(C-0) {ex_related_(X,Y,"f"):ex_related_(X,Y,"t*");s30_(Y,"f"):ex_related_(X,Y,"t*"),not ex_related_(X,Y,"f")} (C-0):-s29_(X,"f"),#count {Y:ex_related_(X,Y,"t*")}=C,C>0 .
1 {s30_(Y,"t*"):ex_related_(X,Y,"t**")} 1:-s29_(X,"t*") .
s31_(X,"f"):-s30_(X,"t*") .
s31_(X,"t*"):-s30_(X,"f") .


s1_(X,"f");s26_(X,"f");s28_(X,"f"):-ex_APGARObservationShape__related_(X,"f") .
s32_(X,"t*"):-ex_APGARObservationShape_(X,"t*") .
ex_APGARObservationShape__related_(X,"t*"):-s32_(X,"t*") .
ex_APGARObservationShape__related_(X,"f"):-s32_(X,"f") .

% sh:qualifiedMinCount 3 for ex_APGARObservationShape__related
s33_(X,"t*"):-ex_APGARObservationShape__related_(X,"t*") .
ex_related_(X,@new(s33,X,ex_related,1..1),"t"):-choose(s33,X,ex_related,1) .
ex_related_(X,@new(s33,X,ex_related,1..2),"t"):-choose(s33,X,ex_related,2) .
ex_related_(X,@new(s33,X,ex_related,1..3),"t"):-choose(s33,X,ex_related,3) .
choose(s33,X,ex_related,3);choose(s33,X,ex_related,2);choose(s33,X,ex_related,1);choose(s33,X,ex_related,0):-s33_(X,"t*") .
0 {ex_related_(X,Y,"t"):const(Y)} 1:-s33_(X,"t*") .
(C-2) {ex_related_(X,Y,"f"):ex_related_(X,Y,"t*");s34_(Y,"f"):ex_related_(X,Y,"t*"),not ex_related_(X,Y,"f")} (C-2):-s33_(X,"f"),#count {Y:ex_related_(X,Y,"t*")}=C,C>2 .
3 {s34_(Y,"t*"):ex_related_(X,Y,"t**")} 3:-s33_(X,"t*") .

bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"t*"):-s34_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"f"):-s34_(X,"f") .

s35_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"t*") .
0 {ex_related_target_(X,Y,"t"):const(Y)} 1:-s35_(X,"t*") .
(C-0) {ex_related_target_(X,Y,"f"):ex_related_target_(X,Y,"t*");s36_(Y,"f"):ex_related_target_(X,Y,"t*"),not ex_related_target_(X,Y,"f")} (C-0):-s35_(X,"f"),#count {Y:ex_related_target_(X,Y,"t*")}=C,C>0 .
0 {s36_(Y,"t*"):ex_related_target_(X,Y,"t**")} 1:-s35_(X,"t*") .

bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*"):-s36_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"f"):-s36_(X,"f") .

s37_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
ex_reference_(X,@new(s37,X,ex_reference,1..1),"t"):-choose(s37,X,ex_reference,1) .
choose(s37,X,ex_reference,1);choose(s37,X,ex_reference,0):-s37_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s37_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s38_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s37_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
1 {s38_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s37_(X,"t*") .


s39_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s39_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s40_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s39_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
0 {s40_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s39_(X,"t*") .


s41_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
s42_(X,"f"):-s41_(X,"t*") .
s42_(X,"t*"):-s41_(X,"f") .
ex_reference_(X,@new(s42,X,ex_reference,1..1),"t"):-choose(s42,X,ex_reference,1) .
choose(s42,X,ex_reference,1);choose(s42,X,ex_reference,0):-s42_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s42_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s43_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s42_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
1 {s43_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s42_(X,"t*") .
s44_(X,"f"):-s43_(X,"t*") .
s44_(X,"t*"):-s43_(X,"f") .


s37_(X,"f");s39_(X,"f");s41_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"f") .

s45_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"t*") .
s46_(X,"f"):-s45_(X,"t*") .
s46_(X,"t*"):-s45_(X,"f") .
ex_related_target_(X,@new(s46,X,ex_related_target,1..1),"t"):-choose(s46,X,ex_related_target,1) .
choose(s46,X,ex_related_target,1);choose(s46,X,ex_related_target,0):-s46_(X,"t*") .
0 {ex_related_target_(X,Y,"t"):const(Y)} 1:-s46_(X,"t*") .
(C-0) {ex_related_target_(X,Y,"f"):ex_related_target_(X,Y,"t*");s47_(Y,"f"):ex_related_target_(X,Y,"t*"),not ex_related_target_(X,Y,"f")} (C-0):-s46_(X,"f"),#count {Y:ex_related_target_(X,Y,"t*")}=C,C>0 .
1 {s47_(Y,"t*"):ex_related_target_(X,Y,"t**")} 1:-s46_(X,"t*") .
s48_(X,"f"):-s47_(X,"t*") .
s48_(X,"t*"):-s47_(X,"f") .

bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*"):-s48_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"f"):-s48_(X,"f") .

s49_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
ex_reference_(X,@new(s49,X,ex_reference,1..1),"t"):-choose(s49,X,ex_reference,1) .
choose(s49,X,ex_reference,1);choose(s49,X,ex_reference,0):-s49_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s49_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s50_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s49_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
1 {s50_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s49_(X,"t*") .


s51_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s51_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s52_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s51_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
0 {s52_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s51_(X,"t*") .


s53_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"t*") .
s54_(X,"f"):-s53_(X,"t*") .
s54_(X,"t*"):-s53_(X,"f") .
ex_reference_(X,@new(s54,X,ex_reference,1..1),"t"):-choose(s54,X,ex_reference,1) .
choose(s54,X,ex_reference,1);choose(s54,X,ex_reference,0):-s54_(X,"t*") .
0 {ex_reference_(X,Y,"t"):const(Y)} 1:-s54_(X,"t*") .
(C-0) {ex_reference_(X,Y,"f"):ex_reference_(X,Y,"t*");s55_(Y,"f"):ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f")} (C-0):-s54_(X,"f"),#count {Y:ex_reference_(X,Y,"t*")}=C,C>0 .
1 {s55_(Y,"t*"):ex_reference_(X,Y,"t**")} 1:-s54_(X,"t*") .
s56_(X,"f"):-s55_(X,"t*") .
s56_(X,"t*"):-s55_(X,"f") .


s49_(X,"f");s51_(X,"f");s53_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc1892_(X,"f") .

s35_(X,"f");s45_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc1890_(X,"f") .

s57_(X,"t*"):-ex_APGARObservationShape__related_(X,"t*") .
0 {ex_related_(X,Y,"t"):const(Y)} 1:-s57_(X,"t*") .
(C-0) {ex_related_(X,Y,"f"):ex_related_(X,Y,"t*");s58_(Y,"f"):ex_related_(X,Y,"t*"),not ex_related_(X,Y,"f")} (C-0):-s57_(X,"f"),#count {Y:ex_related_(X,Y,"t*")}=C,C>0 .
0 {s58_(Y,"t*"):ex_related_(X,Y,"t**")} 1:-s57_(X,"t*") .


s59_(X,"t*"):-ex_APGARObservationShape__related_(X,"t*") .
s60_(X,"f"):-s59_(X,"t*") .
s60_(X,"t*"):-s59_(X,"f") .
ex_related_(X,@new(s60,X,ex_related,1..1),"t"):-choose(s60,X,ex_related,1) .
choose(s60,X,ex_related,1);choose(s60,X,ex_related,0):-s60_(X,"t*") .
0 {ex_related_(X,Y,"t"):const(Y)} 1:-s60_(X,"t*") .
(C-0) {ex_related_(X,Y,"f"):ex_related_(X,Y,"t*");s61_(Y,"f"):ex_related_(X,Y,"t*"),not ex_related_(X,Y,"f")} (C-0):-s60_(X,"f"),#count {Y:ex_related_(X,Y,"t*")}=C,C>0 .
1 {s61_(Y,"t*"):ex_related_(X,Y,"t**")} 1:-s60_(X,"t*") .
s62_(X,"f"):-s61_(X,"t*") .
s62_(X,"t*"):-s61_(X,"f") .


s33_(X,"f");s57_(X,"f");s59_(X,"f"):-ex_APGARObservationShape__related_(X,"f") .
s0_(X,"f");s32_(X,"f"):-ex_APGARObservationShape_(X,"f") .

% Interpretation Rules

ex_related_(X,Y,"t**"):-ex_related_(X,Y,"t*"),not ex_related_(X,Y,"f") .
ex_APGARObservationShape__related_st_(X,Y,"t**"):-ex_related_(X,Y,"t**"),ex_APGARObservationShape__related_st_(X,Y,"t*"),not ex_APGARObservationShape__related_st_(X,Y,"f") .
ex_related_target_(X,Y,"t**"):-ex_related_target_(X,Y,"t*"),not ex_related_target_(X,Y,"f") .
bnode_74aa001dde2041f3974401e8673c33cc1890_st_(X,Y,"t**"):-ex_related_target_(X,Y,"t**"),bnode_74aa001dde2041f3974401e8673c33cc1890_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc1890_st_(X,Y,"f") .
ex_reference_(X,Y,"t**"):-ex_reference_(X,Y,"t*"),not ex_reference_(X,Y,"f") .
bnode_74aa001dde2041f3974401e8673c33cc1892_st_(X,Y,"t**"):-ex_reference_(X,Y,"t**"),bnode_74aa001dde2041f3974401e8673c33cc1892_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc1892_st_(X,Y,"f") .

% Program Constraints

:-ex_related_(X,Y,"t"),ex_related_(X,Y,"f") .
:-ex_related_target_(X,Y,"t"),ex_related_target_(X,Y,"f") .
:-ex_reference_(X,Y,"t"),ex_reference_(X,Y,"f") .
:-s7_(X,"t*"),X!="ex_something" .
:-s7_(X,"f"),X="ex_something" .
:-s9_(X,"f") .
:-s13_(X,"f") .
:-s19_(X,"t*"),X!="ex_something" .
:-s19_(X,"f"),X="ex_something" .
:-s21_(X,"f") .
:-s25_(X,"f") .
:-s27_(X,"f") .
:-s31_(X,"f") .
:-s38_(X,"t*"),X!="ex_something" .
:-s38_(X,"f"),X="ex_something" .
:-s40_(X,"f") .
:-s44_(X,"f") .
:-s50_(X,"t*"),X!="ex_something" .
:-s50_(X,"f"),X="ex_something" .
:-s52_(X,"f") .
:-s56_(X,"f") .
:-s58_(X,"f") .
:-s62_(X,"f") .

% Change Set Rules

add(ex_related(X,Y)):-ex_related_(X,Y,"t**"),not ex_related(X,Y) .
del(ex_related(X,Y)):-ex_related_(X,Y,"f"),ex_related(X,Y) .
#minimize { 1@1,X,Y: ex_related_(X,Y,"t"), const(Y) } .
add(ex_related_target(X,Y)):-ex_related_target_(X,Y,"t**"),not ex_related_target(X,Y) .
del(ex_related_target(X,Y)):-ex_related_target_(X,Y,"f"),ex_related_target(X,Y) .
#minimize { 1@1,X,Y: ex_related_target_(X,Y,"t"), const(Y) } .
add(ex_reference(X,Y)):-ex_reference_(X,Y,"t**"),not ex_reference(X,Y) .
del(ex_reference(X,Y)):-ex_reference_(X,Y,"f"),ex_reference(X,Y) .
#minimize { 1@1,X,Y: ex_reference_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 1@2,A: add(A); 1@2,D: del(D) } .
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
