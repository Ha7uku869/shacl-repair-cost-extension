
% Graph Data

ex_RectangleWithArea("ex_InvalidRectangle1") .
ex_height("ex_InvalidRectangle1","3") .
xsd_integer("3") .
ex_RectangleWithArea("ex_InvalidRectangle2") .
rdfs_Class("ex_RectangleWithArea") .
sh_NodeShape("ex_RectangleWithArea") .
rdfs_subClassOf("ex_RectangleWithArea","rdfs_Resource") .
sh_or("ex_RectangleWithArea","bnode_74aa001dde2041f3974401e8673c33cc2359") .
rdf_first("bnode_74aa001dde2041f3974401e8673c33cc2359","bnode_74aa001dde2041f3974401e8673c33cc2360") .
sh_property("bnode_74aa001dde2041f3974401e8673c33cc2360","bnode_74aa001dde2041f3974401e8673c33cc2361") .
sh_path("bnode_74aa001dde2041f3974401e8673c33cc2361","ex_height") .
sh_minCount("bnode_74aa001dde2041f3974401e8673c33cc2361","1") .
xsd_integer("1") .
sh_property("bnode_74aa001dde2041f3974401e8673c33cc2360","bnode_74aa001dde2041f3974401e8673c33cc2362") .
sh_path("bnode_74aa001dde2041f3974401e8673c33cc2362","ex_width") .
sh_minCount("bnode_74aa001dde2041f3974401e8673c33cc2362","1") .
rdf_rest("bnode_74aa001dde2041f3974401e8673c33cc2359","bnode_74aa001dde2041f3974401e8673c33cc2363") .
rdf_first("bnode_74aa001dde2041f3974401e8673c33cc2363","bnode_74aa001dde2041f3974401e8673c33cc2364") .
sh_property("bnode_74aa001dde2041f3974401e8673c33cc2364","bnode_74aa001dde2041f3974401e8673c33cc2365") .
sh_path("bnode_74aa001dde2041f3974401e8673c33cc2365","ex_area") .
sh_minCount("bnode_74aa001dde2041f3974401e8673c33cc2365","1") .
rdf_rest("bnode_74aa001dde2041f3974401e8673c33cc2363","rdf_nil") .
ex_RectangleWithArea("ex_ValidRectangle1") .
ex_height("ex_ValidRectangle1","3") .
ex_width("ex_ValidRectangle1","2") .
xsd_integer("2") .
ex_RectangleWithArea("ex_ValidRectangle2") .
ex_area("ex_ValidRectangle2","6") .
xsd_integer("6") .
ex_height("ex_ValidRectangle2","3") .
ex_width("ex_ValidRectangle2","2") .
ex_RectangleWithArea("ex_ValidRectangle3") .
ex_area("ex_ValidRectangle3","6") .
ex_height("ex_ValidRectangle3","3") .
mf_Manifest("http://repairs.shacl.org") .
mf_entries("http://repairs.shacl.org","bnode_74aa001dde2041f3974401e8673c33cc2366") .
rdf_first("bnode_74aa001dde2041f3974401e8673c33cc2366","http://repairs.shacl.org/or-001") .
rdf_rest("bnode_74aa001dde2041f3974401e8673c33cc2366","rdf_nil") .
sht_Validate("http://repairs.shacl.org/or-001") .
rdfs_label("http://repairs.shacl.org/or-001","Test of sh:or at node shape 001") .
xsd_string("Test of sh:or at node shape 001") .
mf_action("http://repairs.shacl.org/or-001","bnode_74aa001dde2041f3974401e8673c33cc2367") .
sht_dataGraph("bnode_74aa001dde2041f3974401e8673c33cc2367","http://repairs.shacl.org") .
sht_shapesGraph("bnode_74aa001dde2041f3974401e8673c33cc2367","http://repairs.shacl.org") .
mf_result("http://repairs.shacl.org/or-001","bnode_74aa001dde2041f3974401e8673c33cc2368") .
sh_ValidationReport("bnode_74aa001dde2041f3974401e8673c33cc2368") .
sh_conforms("bnode_74aa001dde2041f3974401e8673c33cc2368","false") .
xsd_boolean("false") .
sh_result("bnode_74aa001dde2041f3974401e8673c33cc2368","bnode_74aa001dde2041f3974401e8673c33cc2369") .
sh_ValidationResult("bnode_74aa001dde2041f3974401e8673c33cc2369") .
sh_focusNode("bnode_74aa001dde2041f3974401e8673c33cc2369","ex_InvalidRectangle1") .
sh_resultSeverity("bnode_74aa001dde2041f3974401e8673c33cc2369","sh_Violation") .
sh_sourceConstraintComponent("bnode_74aa001dde2041f3974401e8673c33cc2369","sh_OrConstraintComponent") .
sh_sourceShape("bnode_74aa001dde2041f3974401e8673c33cc2369","ex_RectangleWithArea") .
sh_value("bnode_74aa001dde2041f3974401e8673c33cc2369","ex_InvalidRectangle1") .
sh_result("bnode_74aa001dde2041f3974401e8673c33cc2368","bnode_74aa001dde2041f3974401e8673c33cc2370") .
sh_ValidationResult("bnode_74aa001dde2041f3974401e8673c33cc2370") .
sh_focusNode("bnode_74aa001dde2041f3974401e8673c33cc2370","ex_InvalidRectangle2") .
sh_resultSeverity("bnode_74aa001dde2041f3974401e8673c33cc2370","sh_Violation") .
sh_sourceConstraintComponent("bnode_74aa001dde2041f3974401e8673c33cc2370","sh_OrConstraintComponent") .
sh_sourceShape("bnode_74aa001dde2041f3974401e8673c33cc2370","ex_RectangleWithArea") .
sh_value("bnode_74aa001dde2041f3974401e8673c33cc2370","ex_InvalidRectangle2") .
mf_status("http://repairs.shacl.org/or-001","sht_approved") .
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

targetNode("ex_InvalidRectangle2",ex_RectangleWithArea) .
targetNode("ex_InvalidRectangle1",ex_RectangleWithArea) .
targetNode("ex_ValidRectangle3",ex_RectangleWithArea) .
targetNode("ex_ValidRectangle1",ex_RectangleWithArea) .
targetNode("ex_ValidRectangle2",ex_RectangleWithArea) .

% Constants


% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
ex_RectangleWithArea_("ex_InvalidRectangle2","t*"):-actualTarget("ex_InvalidRectangle2",ex_RectangleWithArea) .
ex_RectangleWithArea_("ex_InvalidRectangle1","t*"):-actualTarget("ex_InvalidRectangle1",ex_RectangleWithArea) .
ex_RectangleWithArea_("ex_ValidRectangle3","t*"):-actualTarget("ex_ValidRectangle3",ex_RectangleWithArea) .
ex_RectangleWithArea_("ex_ValidRectangle1","t*"):-actualTarget("ex_ValidRectangle1",ex_RectangleWithArea) .
ex_RectangleWithArea_("ex_ValidRectangle2","t*"):-actualTarget("ex_ValidRectangle2",ex_RectangleWithArea) .

% Annotation Rules

ex_height_(X,Y,"t*"):-ex_height(X,Y) .
ex_height_(X,Y,"t*"):-ex_height_(X,Y,"t") .
bnode_74aa001dde2041f3974401e8673c33cc2373_st_(X,Y,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2373_(X,_),ex_height_(X,Y,"t*") .
ex_width_(X,Y,"t*"):-ex_width(X,Y) .
ex_width_(X,Y,"t*"):-ex_width_(X,Y,"t") .
bnode_74aa001dde2041f3974401e8673c33cc2374_st_(X,Y,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2374_(X,_),ex_width_(X,Y,"t*") .
ex_area_(X,Y,"t*"):-ex_area(X,Y) .
ex_area_(X,Y,"t*"):-ex_area_(X,Y,"t") .
bnode_74aa001dde2041f3974401e8673c33cc2377_st_(X,Y,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2377_(X,_),ex_area_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-ex_RectangleWithArea_(X,"f") .
bnode_74aa001dde2041f3974401e8673c33cc2373_(X,"t*"):-s0_(X,"t*") .

% sh:minCount 1 for bnode_74aa001dde2041f3974401e8673c33cc2373
s1_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2373_(X,"t*") .
ex_height_(X,@new(s1,X,ex_height,1..1),"t"):-choose(s1,X,ex_height,1) .
choose(s1,X,ex_height,1);choose(s1,X,ex_height,0):-s1_(X,"t*") .
(C-0) {ex_height_(X,Y,"f"):ex_height_(X,Y,"t*");s2_(Y,"f"):ex_height_(X,Y,"t*"),not ex_height_(X,Y,"f")} (C-0):-s1_(X,"f"),#count {Y:ex_height_(X,Y,"t*")}=C,C>0 .
ex_height_(X,Y,"f"):-ex_height_(X,Y,"t*"),ex_height_(X,Y,"f") .
1 {s2_(Y,"t*"):ex_height_(X,Y,"t**")} 1:-s1_(X,"t*") .


% universal for bnode_74aa001dde2041f3974401e8673c33cc2373
s3_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2373_(X,"t*") .
s4_(X,"f"):-s3_(X,"t*") .
s4_(X,"t*"):-s3_(X,"f") .
ex_height_(X,@new(s4,X,ex_height,1..1),"t"):-choose(s4,X,ex_height,1) .
choose(s4,X,ex_height,1);choose(s4,X,ex_height,0):-s4_(X,"t*") .
(C-0) {ex_height_(X,Y,"f"):ex_height_(X,Y,"t*");s5_(Y,"f"):ex_height_(X,Y,"t*"),not ex_height_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:ex_height_(X,Y,"t*")}=C,C>0 .
1 {s5_(Y,"t*"):ex_height_(X,Y,"t**")} 1:-s4_(X,"t*") .
s6_(X,"f"):-s5_(X,"t*") .
s6_(X,"t*"):-s5_(X,"f") .


s1_(X,"f");s3_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc2373_(X,"f") .
bnode_74aa001dde2041f3974401e8673c33cc2374_(X,"t*"):-s0_(X,"t*") .

% sh:minCount 1 for bnode_74aa001dde2041f3974401e8673c33cc2374
s7_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2374_(X,"t*") .
ex_width_(X,@new(s7,X,ex_width,1..1),"t"):-choose(s7,X,ex_width,1) .
choose(s7,X,ex_width,1);choose(s7,X,ex_width,0):-s7_(X,"t*") .
(C-0) {ex_width_(X,Y,"f"):ex_width_(X,Y,"t*");s8_(Y,"f"):ex_width_(X,Y,"t*"),not ex_width_(X,Y,"f")} (C-0):-s7_(X,"f"),#count {Y:ex_width_(X,Y,"t*")}=C,C>0 .
ex_width_(X,Y,"f"):-ex_width_(X,Y,"t*"),ex_width_(X,Y,"f") .
1 {s8_(Y,"t*"):ex_width_(X,Y,"t**")} 1:-s7_(X,"t*") .


% universal for bnode_74aa001dde2041f3974401e8673c33cc2374
s9_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2374_(X,"t*") .
s10_(X,"f"):-s9_(X,"t*") .
s10_(X,"t*"):-s9_(X,"f") .
ex_width_(X,@new(s10,X,ex_width,1..1),"t"):-choose(s10,X,ex_width,1) .
choose(s10,X,ex_width,1);choose(s10,X,ex_width,0):-s10_(X,"t*") .
(C-0) {ex_width_(X,Y,"f"):ex_width_(X,Y,"t*");s11_(Y,"f"):ex_width_(X,Y,"t*"),not ex_width_(X,Y,"f")} (C-0):-s10_(X,"f"),#count {Y:ex_width_(X,Y,"t*")}=C,C>0 .
1 {s11_(Y,"t*"):ex_width_(X,Y,"t**")} 1:-s10_(X,"t*") .
s12_(X,"f"):-s11_(X,"t*") .
s12_(X,"t*"):-s11_(X,"f") .


s7_(X,"f");s9_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc2374_(X,"f") .
bnode_74aa001dde2041f3974401e8673c33cc2373_(X,"f");bnode_74aa001dde2041f3974401e8673c33cc2374_(X,"f"):-s0_(X,"f") .
s13_(X,"f"):-ex_RectangleWithArea_(X,"f") .
bnode_74aa001dde2041f3974401e8673c33cc2377_(X,"t*"):-s13_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc2377_(X,"f"):-s13_(X,"f") .

% sh:minCount 1 for bnode_74aa001dde2041f3974401e8673c33cc2377
s14_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2377_(X,"t*") .
ex_area_(X,@new(s14,X,ex_area,1..1),"t"):-choose(s14,X,ex_area,1) .
choose(s14,X,ex_area,1);choose(s14,X,ex_area,0):-s14_(X,"t*") .
(C-0) {ex_area_(X,Y,"f"):ex_area_(X,Y,"t*");s15_(Y,"f"):ex_area_(X,Y,"t*"),not ex_area_(X,Y,"f")} (C-0):-s14_(X,"f"),#count {Y:ex_area_(X,Y,"t*")}=C,C>0 .
ex_area_(X,Y,"f"):-ex_area_(X,Y,"t*"),ex_area_(X,Y,"f") .
1 {s15_(Y,"t*"):ex_area_(X,Y,"t**")} 1:-s14_(X,"t*") .


% universal for bnode_74aa001dde2041f3974401e8673c33cc2377
s16_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc2377_(X,"t*") .
s17_(X,"f"):-s16_(X,"t*") .
s17_(X,"t*"):-s16_(X,"f") .
ex_area_(X,@new(s17,X,ex_area,1..1),"t"):-choose(s17,X,ex_area,1) .
choose(s17,X,ex_area,1);choose(s17,X,ex_area,0):-s17_(X,"t*") .
(C-0) {ex_area_(X,Y,"f"):ex_area_(X,Y,"t*");s18_(Y,"f"):ex_area_(X,Y,"t*"),not ex_area_(X,Y,"f")} (C-0):-s17_(X,"f"),#count {Y:ex_area_(X,Y,"t*")}=C,C>0 .
1 {s18_(Y,"t*"):ex_area_(X,Y,"t**")} 1:-s17_(X,"t*") .
s19_(X,"f"):-s18_(X,"t*") .
s19_(X,"t*"):-s18_(X,"f") .


s14_(X,"f");s16_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc2377_(X,"f") .
s0_(X,"t*");s13_(X,"t*"):-ex_RectangleWithArea_(X,"t*") .

% Interpretation Rules

ex_height_(X,Y,"t**"):-ex_height_(X,Y,"t*"),not ex_height_(X,Y,"f") .
bnode_74aa001dde2041f3974401e8673c33cc2373_st_(X,Y,"t**"):-ex_height_(X,Y,"t**"),bnode_74aa001dde2041f3974401e8673c33cc2373_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc2373_st_(X,Y,"f") .
ex_width_(X,Y,"t**"):-ex_width_(X,Y,"t*"),not ex_width_(X,Y,"f") .
bnode_74aa001dde2041f3974401e8673c33cc2374_st_(X,Y,"t**"):-ex_width_(X,Y,"t**"),bnode_74aa001dde2041f3974401e8673c33cc2374_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc2374_st_(X,Y,"f") .
ex_area_(X,Y,"t**"):-ex_area_(X,Y,"t*"),not ex_area_(X,Y,"f") .
bnode_74aa001dde2041f3974401e8673c33cc2377_st_(X,Y,"t**"):-ex_area_(X,Y,"t**"),bnode_74aa001dde2041f3974401e8673c33cc2377_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc2377_st_(X,Y,"f") .

% Program Constraints

:-ex_height_(X,Y,"t"),ex_height_(X,Y,"f") .
:-s2_(X,"f") .
:-s6_(X,"f") .
:-ex_width_(X,Y,"t"),ex_width_(X,Y,"f") .
:-s8_(X,"f") .
:-s12_(X,"f") .
:-ex_area_(X,Y,"t"),ex_area_(X,Y,"f") .
:-s15_(X,"f") .
:-s19_(X,"f") .

% Change Set Rules

add(ex_height(X,Y)):-ex_height_(X,Y,"t**"),not ex_height(X,Y) .
del(ex_height(X,Y)):-ex_height_(X,Y,"f"),ex_height(X,Y) .
add(ex_width(X,Y)):-ex_width_(X,Y,"t**"),not ex_width(X,Y) .
del(ex_width(X,Y)):-ex_width_(X,Y,"f"),ex_width(X,Y) .
add(ex_area(X,Y)):-ex_area_(X,Y,"t**"),not ex_area(X,Y) .
del(ex_area(X,Y)):-ex_area_(X,Y,"f"),ex_area(X,Y) .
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
