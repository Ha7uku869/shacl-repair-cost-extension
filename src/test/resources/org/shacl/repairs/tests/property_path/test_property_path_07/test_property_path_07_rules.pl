
% Graph Data

d_enrolledIn("d_ben","d_bn1") .
d_hasId("d_bn1","Math 1") .
xsd_string("Math 1") .
d_hasId("d_bn1","Math 2") .
xsd_string("Math 2") .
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

targetNode("d_ben",d_StudentShape) .
targetNode("d_ben",d_CutShape) .

% Constants


% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_StudentShape_("d_ben","t*"):-actualTarget("d_ben",d_StudentShape) .
d_CutShape_("d_ben","t*"):-actualTarget("d_ben",d_CutShape) .

% Annotation Rules

d_enrolledIn_(X,Y,"t*"):-d_enrolledIn(X,Y) .
d_enrolledIn_(X,Y,"t*"):-d_enrolledIn_(X,Y,"t") .
d_hasId_(X,Y,"t*"):-d_hasId(X,Y) .
d_hasId_(X,Y,"t*"):-d_hasId_(X,Y,"t") .
bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,X1,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc973_(X,_),d_enrolledIn_(X,X0,"t*"),d_hasId_(X0,X1,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc976_st_(X,Y,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc976_(X,_),d_enrolledIn_(X,Y,"t*") .

% Repair Rules

s0_(X,"t*"):-d_StudentShape_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc973_(X,"t*"):-s0_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc973_(X,"f"):-s0_(X,"f") .


% sh:maxCount 1 for bnode_74aa001dde2041f3974401e8673c33cc973
s1_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc973_(X,"t*") .
s2_(X,"f"):-s1_(X,"t*") .
s2_(X,"t*"):-s1_(X,"f") .
bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,@new(s2,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1..1),"t"):-choose(s2,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1) .
bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,@new(s2,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1..2),"t"):-choose(s2,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,2) .
choose(s2,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,2);choose(s2,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1);choose(s2,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,0):-s2_(X,"t*") .
choose(bnode_74aa001dde2041f3974401e8673c33cc973_st,X,d_enrolledIn,1);choose(bnode_74aa001dde2041f3974401e8673c33cc973_st,X,d_enrolledIn,0):-bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t") .
d_enrolledIn_(X,@new(bnode_74aa001dde2041f3974401e8673c33cc973_st,X,d_enrolledIn,1),"t"):-choose(bnode_74aa001dde2041f3974401e8673c33cc973_st,X,d_enrolledIn,1),bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t") .
0 {d_hasId_(X0,Y,"t")} 1:-d_enrolledIn_(X,X0,"t**"),bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t") .
(C-1) {bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*");s3_(Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f")} (C-1):-s2_(X,"f"),#count {Y:bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*")}=C,C>1 .
d_enrolledIn_(X,X0,"f");d_hasId_(X0,X1,"f"):-d_enrolledIn_(X,X0,"t*"),d_hasId_(X0,X1,"t*"),bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,X1,"f") .
2 {s3_(Y,"t*"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t**")} 2:-s2_(X,"t*") .


% sh:minCount 0 for bnode_74aa001dde2041f3974401e8673c33cc973
s4_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc973_(X,"t*") .
(C-0) {bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*");s5_(Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*")}=C,C>0 .
0 {s5_(Y,"t*"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t**")} 0:-s4_(X,"t*") .


% universal for bnode_74aa001dde2041f3974401e8673c33cc973
s6_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc973_(X,"t*") .
s7_(X,"f"):-s6_(X,"t*") .
s7_(X,"t*"):-s6_(X,"f") .
bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,@new(s7,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1..1),"t"):-choose(s7,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1) .
choose(s7,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1);choose(s7,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,0):-s7_(X,"t*") .
(C-0) {bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*");s8_(Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f")} (C-0):-s7_(X,"f"),#count {Y:bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*")}=C,C>0 .
1 {s8_(Y,"t*"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t**")} 1:-s7_(X,"t*") .
s9_(X,"f"):-s8_(X,"t*") .
s9_(X,"t*"):-s8_(X,"f") .


s1_(X,"f");s4_(X,"f");s6_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc973_(X,"f") .
s10_(X,"t*"):-d_StudentShape_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc973_(X,"t*"):-s10_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc973_(X,"f"):-s10_(X,"f") .


% sh:minCount 1 for bnode_74aa001dde2041f3974401e8673c33cc973
s11_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc973_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,@new(s11,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1..1),"t"):-choose(s11,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1) .
choose(s11,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1);choose(s11,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,0):-s11_(X,"t*") .
(C-0) {bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*");s12_(Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f")} (C-0):-s11_(X,"f"),#count {Y:bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*")}=C,C>0 .
1 {s12_(Y,"t*"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t**")} 1:-s11_(X,"t*") .


s13_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc973_(X,"t*") .
s14_(X,"f"):-s13_(X,"t*") .
s14_(X,"t*"):-s13_(X,"f") .
bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,@new(s14,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1..1),"t"):-choose(s14,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1) .
choose(s14,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,1);choose(s14,X,bnode_74aa001dde2041f3974401e8673c33cc973_st,0):-s14_(X,"t*") .
(C-0) {bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*");s15_(Y,"f"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f")} (C-0):-s14_(X,"f"),#count {Y:bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t*")}=C,C>0 .
1 {s15_(Y,"t*"):bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t**")} 1:-s14_(X,"t*") .
s16_(X,"f"):-s15_(X,"t*") .
s16_(X,"t*"):-s15_(X,"f") .


s11_(X,"f");s13_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc973_(X,"f") .
s0_(X,"f");s10_(X,"f"):-d_StudentShape_(X,"f") .
bnode_74aa001dde2041f3974401e8673c33cc976_(X,"t*"):-d_CutShape_(X,"t*") .
bnode_74aa001dde2041f3974401e8673c33cc976_(X,"f"):-d_CutShape_(X,"f") .

% sh:maxCount 0 for bnode_74aa001dde2041f3974401e8673c33cc976
s17_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc976_(X,"t*") .
s18_(X,"f"):-s17_(X,"t*") .
s18_(X,"t*"):-s17_(X,"f") .
d_enrolledIn_(X,@new(s18,X,d_enrolledIn,1..1),"t"):-choose(s18,X,d_enrolledIn,1) .
choose(s18,X,d_enrolledIn,1);choose(s18,X,d_enrolledIn,0):-s18_(X,"t*") .
(C-0) {d_enrolledIn_(X,Y,"f"):d_enrolledIn_(X,Y,"t*");s19_(Y,"f"):d_enrolledIn_(X,Y,"t*"),not d_enrolledIn_(X,Y,"f")} (C-0):-s18_(X,"f"),#count {Y:d_enrolledIn_(X,Y,"t*")}=C,C>0 .
d_enrolledIn_(X,Y,"f"):-d_enrolledIn_(X,Y,"t*"),d_enrolledIn_(X,Y,"f") .
1 {s19_(Y,"t*"):d_enrolledIn_(X,Y,"t**")} 1:-s18_(X,"t*") .


% sh:minCount 0 for bnode_74aa001dde2041f3974401e8673c33cc976
s20_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc976_(X,"t*") .
(C-0) {d_enrolledIn_(X,Y,"f"):d_enrolledIn_(X,Y,"t*");s21_(Y,"f"):d_enrolledIn_(X,Y,"t*"),not d_enrolledIn_(X,Y,"f")} (C-0):-s20_(X,"f"),#count {Y:d_enrolledIn_(X,Y,"t*")}=C,C>0 .
0 {s21_(Y,"t*"):d_enrolledIn_(X,Y,"t**")} 0:-s20_(X,"t*") .


% universal for bnode_74aa001dde2041f3974401e8673c33cc976
s22_(X,"t*"):-bnode_74aa001dde2041f3974401e8673c33cc976_(X,"t*") .
s23_(X,"f"):-s22_(X,"t*") .
s23_(X,"t*"):-s22_(X,"f") .
d_enrolledIn_(X,@new(s23,X,d_enrolledIn,1..1),"t"):-choose(s23,X,d_enrolledIn,1) .
choose(s23,X,d_enrolledIn,1);choose(s23,X,d_enrolledIn,0):-s23_(X,"t*") .
(C-0) {d_enrolledIn_(X,Y,"f"):d_enrolledIn_(X,Y,"t*");s24_(Y,"f"):d_enrolledIn_(X,Y,"t*"),not d_enrolledIn_(X,Y,"f")} (C-0):-s23_(X,"f"),#count {Y:d_enrolledIn_(X,Y,"t*")}=C,C>0 .
1 {s24_(Y,"t*"):d_enrolledIn_(X,Y,"t**")} 1:-s23_(X,"t*") .
s25_(X,"f"):-s24_(X,"t*") .
s25_(X,"t*"):-s24_(X,"f") .


s17_(X,"f");s20_(X,"f");s22_(X,"f"):-bnode_74aa001dde2041f3974401e8673c33cc976_(X,"f") .

% Interpretation Rules

d_enrolledIn_(X,Y,"t**"):-d_enrolledIn_(X,Y,"t*"),not d_enrolledIn_(X,Y,"f") .
d_hasId_(X,Y,"t**"):-d_hasId_(X,Y,"t*"),not d_hasId_(X,Y,"f") .
bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,X1,"t**"):-bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,X1,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,X1,"f"),d_enrolledIn_(X,X0,"t**"),d_hasId_(X0,X1,"t**") .
bnode_74aa001dde2041f3974401e8673c33cc976_st_(X,Y,"t**"):-d_enrolledIn_(X,Y,"t**"),bnode_74aa001dde2041f3974401e8673c33cc976_st_(X,Y,"t*"),not bnode_74aa001dde2041f3974401e8673c33cc976_st_(X,Y,"f") .

% Program Constraints

:-d_enrolledIn_(X,Y,"t"),d_enrolledIn_(X,Y,"f") .
:-d_hasId_(X,Y,"t"),d_hasId_(X,Y,"f") .
:-bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"t"),bnode_74aa001dde2041f3974401e8673c33cc973_st_(X,Y,"f") .
:-s3_(X,"f") .
:-s5_(X,"f") .
:-s9_(X,"f") .
:-s12_(X,"f") .
:-s16_(X,"f") .
:-s19_(X,"f") .
:-s21_(X,"f") .
:-s25_(X,"f") .

% Change Set Rules

add(d_enrolledIn(X,Y)):-d_enrolledIn_(X,Y,"t**"),not d_enrolledIn(X,Y) .
del(d_enrolledIn(X,Y)):-d_enrolledIn_(X,Y,"f"),d_enrolledIn(X,Y) .
add(d_hasId(X,Y)):-d_hasId_(X,Y,"t**"),not d_hasId(X,Y) .
del(d_hasId(X,Y)):-d_hasId_(X,Y,"f"),d_hasId(X,Y) .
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
