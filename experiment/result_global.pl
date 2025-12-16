
% Graph Data

d_Employee("d_Bob") .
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

targetNode("d_Bob",d_EmployeeShape) .

% Constants


% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_EmployeeShape_("d_Bob","t*"):-actualTarget("d_Bob",d_EmployeeShape) .

% Annotation Rules

d_hasEmail_(X,Y,"t*"):-d_hasEmail(X,Y) .
d_hasEmail_(X,Y,"t*"):-d_hasEmail_(X,Y,"t") .
bnode_6691a74a1c524074aa2ef1ebbd5b53812_st_(X,Y,"t*"):-bnode_6691a74a1c524074aa2ef1ebbd5b53812_(X,_),d_hasEmail_(X,Y,"t*") .

% Repair Rules

bnode_6691a74a1c524074aa2ef1ebbd5b53812_(X,"t*"):-d_EmployeeShape_(X,"t*") .
bnode_6691a74a1c524074aa2ef1ebbd5b53812_(X,"f"):-d_EmployeeShape_(X,"f") .

% sh:minCount 1 for bnode_6691a74a1c524074aa2ef1ebbd5b53812
s0_(X,"t*"):-bnode_6691a74a1c524074aa2ef1ebbd5b53812_(X,"t*") .
d_hasEmail_(X,@new(s0,X,d_hasEmail,1..1),"t"):-choose(s0,X,d_hasEmail,1) .
choose(s0,X,d_hasEmail,1);choose(s0,X,d_hasEmail,0):-s0_(X,"t*") .
(C-0) {d_hasEmail_(X,Y,"f"):d_hasEmail_(X,Y,"t*");s1_(Y,"f"):d_hasEmail_(X,Y,"t*"),not d_hasEmail_(X,Y,"f")} (C-0):-s0_(X,"f"),#count {Y:d_hasEmail_(X,Y,"t*")}=C,C>0 .
d_hasEmail_(X,Y,"f"):-d_hasEmail_(X,Y,"t*"),d_hasEmail_(X,Y,"f") .
1 {s1_(Y,"t*"):d_hasEmail_(X,Y,"t**")} 1:-s0_(X,"t*") .


% universal for bnode_6691a74a1c524074aa2ef1ebbd5b53812
s2_(X,"t*"):-bnode_6691a74a1c524074aa2ef1ebbd5b53812_(X,"t*") .
s3_(X,"f"):-s2_(X,"t*") .
s3_(X,"t*"):-s2_(X,"f") .
d_hasEmail_(X,@new(s3,X,d_hasEmail,1..1),"t"):-choose(s3,X,d_hasEmail,1) .
choose(s3,X,d_hasEmail,1);choose(s3,X,d_hasEmail,0):-s3_(X,"t*") .
(C-0) {d_hasEmail_(X,Y,"f"):d_hasEmail_(X,Y,"t*");s4_(Y,"f"):d_hasEmail_(X,Y,"t*"),not d_hasEmail_(X,Y,"f")} (C-0):-s3_(X,"f"),#count {Y:d_hasEmail_(X,Y,"t*")}=C,C>0 .
1 {s4_(Y,"t*"):d_hasEmail_(X,Y,"t**")} 1:-s3_(X,"t*") .
s5_(X,"f"):-s4_(X,"t*") .
s5_(X,"t*"):-s4_(X,"f") .


s0_(X,"f");s2_(X,"f"):-bnode_6691a74a1c524074aa2ef1ebbd5b53812_(X,"f") .

% Interpretation Rules

d_hasEmail_(X,Y,"t**"):-d_hasEmail_(X,Y,"t*"),not d_hasEmail_(X,Y,"f") .
bnode_6691a74a1c524074aa2ef1ebbd5b53812_st_(X,Y,"t**"):-d_hasEmail_(X,Y,"t**"),bnode_6691a74a1c524074aa2ef1ebbd5b53812_st_(X,Y,"t*"),not bnode_6691a74a1c524074aa2ef1ebbd5b53812_st_(X,Y,"f") .

% Program Constraints

:-d_hasEmail_(X,Y,"t"),d_hasEmail_(X,Y,"f") .
:-s1_(X,"f") .
:-s5_(X,"f") .

% Change Set Rules

add(d_hasEmail(X,Y)):-d_hasEmail_(X,Y,"t**"),not d_hasEmail(X,Y) .
del(d_hasEmail(X,Y)):-d_hasEmail_(X,Y,"f"),d_hasEmail(X,Y) .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 1@2,A: add(A); 1000@2,D: del(D) } .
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
