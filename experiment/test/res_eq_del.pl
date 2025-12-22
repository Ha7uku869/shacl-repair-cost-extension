
% Graph Data

d_User("d_Alice") .
d_hasID1("d_Alice","12345") .
xsd_string("12345") .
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

targetNode("d_Alice",d_IdentityShape) .

% Constants


% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_IdentityShape_("d_Alice","t*"):-actualTarget("d_Alice",d_IdentityShape) .

% Annotation Rules

d_hasID1_(X,Y,"t*"):-d_hasID1(X,Y) .
d_hasID1_(X,Y,"t*"):-d_hasID1_(X,Y,"t") .
bnode_33e8f2d6823846fe87bf4d89f079ba042_st_(X,Y,"t*"):-bnode_33e8f2d6823846fe87bf4d89f079ba042_(X,_),d_hasID1_(X,Y,"t*") .
d_hasID2_(X,Y,"t*"):-d_hasID2(X,Y) .
d_hasID2_(X,Y,"t*"):-d_hasID2_(X,Y,"t") .

% Repair Rules

bnode_33e8f2d6823846fe87bf4d89f079ba042_(X,"t*"):-d_IdentityShape_(X,"t*") .
bnode_33e8f2d6823846fe87bf4d89f079ba042_(X,"f"):-d_IdentityShape_(X,"f") .

% sh:minCount 0 for bnode_33e8f2d6823846fe87bf4d89f079ba042
s0_(X,"t*"):-bnode_33e8f2d6823846fe87bf4d89f079ba042_(X,"t*") .
(C-0) {d_hasID1_(X,Y,"f"):d_hasID1_(X,Y,"t*");s1_(Y,"f"):d_hasID1_(X,Y,"t*"),not d_hasID1_(X,Y,"f")} (C-0):-s0_(X,"f"),#count {Y:d_hasID1_(X,Y,"t*")}=C,C>0 .
d_hasID1_(X,Y,"f"):-d_hasID1_(X,Y,"t*"),d_hasID1_(X,Y,"f") .
0 {s1_(Y,"t*"):d_hasID1_(X,Y,"t**")} 0:-s0_(X,"t*") .


s2_(X,"t*"):-bnode_33e8f2d6823846fe87bf4d89f079ba042_(X,"t*") .
d_hasID2_(X,Y,"t");d_hasID1_(X,Y,"f"):-s2_(X,"t*"),d_hasID1_(X,Y,"t*") .
d_hasID1_(X,Y,"t");d_hasID2_(X,Y,"f"):-s2_(X,"t*"),d_hasID2_(X,Y,"t*") .
notEquals(s2,X,d_hasID1,d_hasID2):-s2_(X,"f"),d_hasID1_(X,Y,"t*"),not d_hasID2_(X,Y,"t*") .
notEquals(s2,X,d_hasID1,d_hasID2):-s2_(X,"f"),not d_hasID1_(X,Y,"t*"),d_hasID2_(X,Y,"t*") .
1 {d_hasID1_(X,Y,"f"):d_hasID2_(X,Y,"t*");d_hasID2_(X,Y,"f"):d_hasID1_(X,Y,"t*");d_hasID1_(X,@new(s2,X,d_hasID1,1),"t*");d_hasID2_(X,@new(s2,X,d_hasID2,1),"t*")} 1:-s2_(X,"f"),not notEquals(s2,X,d_hasID1,d_hasID2) .

% universal for bnode_33e8f2d6823846fe87bf4d89f079ba042
s3_(X,"t*"):-bnode_33e8f2d6823846fe87bf4d89f079ba042_(X,"t*") .
s4_(X,"f"):-s3_(X,"t*") .
s4_(X,"t*"):-s3_(X,"f") .
d_hasID1_(X,@new(s4,X,d_hasID1,1..1),"t"):-choose(s4,X,d_hasID1,1) .
choose(s4,X,d_hasID1,1);choose(s4,X,d_hasID1,0):-s4_(X,"t*") .
(C-0) {d_hasID1_(X,Y,"f"):d_hasID1_(X,Y,"t*");s5_(Y,"f"):d_hasID1_(X,Y,"t*"),not d_hasID1_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:d_hasID1_(X,Y,"t*")}=C,C>0 .
1 {s5_(Y,"t*"):d_hasID1_(X,Y,"t**")} 1:-s4_(X,"t*") .
s6_(X,"f"):-s5_(X,"t*") .
s6_(X,"t*"):-s5_(X,"f") .


s0_(X,"f");s2_(X,"f");s3_(X,"f"):-bnode_33e8f2d6823846fe87bf4d89f079ba042_(X,"f") .

% Interpretation Rules

d_hasID1_(X,Y,"t**"):-d_hasID1_(X,Y,"t*"),not d_hasID1_(X,Y,"f") .
bnode_33e8f2d6823846fe87bf4d89f079ba042_st_(X,Y,"t**"):-d_hasID1_(X,Y,"t**"),bnode_33e8f2d6823846fe87bf4d89f079ba042_st_(X,Y,"t*"),not bnode_33e8f2d6823846fe87bf4d89f079ba042_st_(X,Y,"f") .
d_hasID2_(X,Y,"t**"):-d_hasID2_(X,Y,"t*"),not d_hasID2_(X,Y,"f") .

% Program Constraints

:-d_hasID1_(X,Y,"t"),d_hasID1_(X,Y,"f") .
:-s1_(X,"f") .
:-s2_(X,"t*"),d_hasID2_(X,Y,"t**"),not d_hasID1_(X,Y,"t**") .
:-s2_(X,"t*"),d_hasID1_(X,Y,"t**"),not d_hasID2_(X,Y,"t**") .
:-d_hasID2_(X,Y,"t"),d_hasID2_(X,Y,"f") .
:-s6_(X,"f") .

% Change Set Rules

add(d_hasID1(X,Y)):-d_hasID1_(X,Y,"t**"),not d_hasID1(X,Y) .
del(d_hasID1(X,Y)):-d_hasID1_(X,Y,"f"),d_hasID1(X,Y) .
add(d_hasID2(X,Y)):-d_hasID2_(X,Y,"t**"),not d_hasID2(X,Y) .
del(d_hasID2(X,Y)):-d_hasID2_(X,Y,"f"),d_hasID2(X,Y) .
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
