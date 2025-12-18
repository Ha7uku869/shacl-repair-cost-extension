
% Graph Data

fibo__fnd__agr__ctr_Contract("d_Contract_Tradeoff_01") .
d_hasStartDate("d_Contract_Tradeoff_01","2025-01-01") .
xsd_date("2025-01-01") .
fibo__fnd__agr__ctr_hasEffectiveDate("d_Contract_Tradeoff_01","2025-04-01") .
xsd_date("2025-04-01") .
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

targetNode("d_Contract_Tradeoff_01",d_DateConsistencyShape) .

% Constants


% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_DateConsistencyShape_("d_Contract_Tradeoff_01","t*"):-actualTarget("d_Contract_Tradeoff_01",d_DateConsistencyShape) .

% Annotation Rules

d_hasStartDate_(X,Y,"t*"):-d_hasStartDate(X,Y) .
d_hasStartDate_(X,Y,"t*"):-d_hasStartDate_(X,Y,"t") .
bnode_096a061cf45d4ae685e16f11a0ef7a142_st_(X,Y,"t*"):-bnode_096a061cf45d4ae685e16f11a0ef7a142_(X,_),d_hasStartDate_(X,Y,"t*") .
fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t*"):-fibo__fnd__agr__ctr_hasEffectiveDate(X,Y) .
fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t*"):-fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t") .

% Repair Rules

bnode_096a061cf45d4ae685e16f11a0ef7a142_(X,"t*"):-d_DateConsistencyShape_(X,"t*") .
bnode_096a061cf45d4ae685e16f11a0ef7a142_(X,"f"):-d_DateConsistencyShape_(X,"f") .

s0_(X,"t*"):-bnode_096a061cf45d4ae685e16f11a0ef7a142_(X,"t*") .
fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t");d_hasStartDate_(X,Y,"f"):-s0_(X,"t*"),d_hasStartDate_(X,Y,"t*") .
d_hasStartDate_(X,Y,"t");fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"f"):-s0_(X,"t*"),fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t*") .
notEquals(s0,X,d_hasStartDate,fibo__fnd__agr__ctr_hasEffectiveDate):-s0_(X,"f"),d_hasStartDate_(X,Y,"t*"),not fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t*") .
notEquals(s0,X,d_hasStartDate,fibo__fnd__agr__ctr_hasEffectiveDate):-s0_(X,"f"),not d_hasStartDate_(X,Y,"t*"),fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t*") .
1 {d_hasStartDate_(X,Y,"f"):fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t*");fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"f"):d_hasStartDate_(X,Y,"t*");d_hasStartDate_(X,@new(s0,X,d_hasStartDate,1),"t*");fibo__fnd__agr__ctr_hasEffectiveDate_(X,@new(s0,X,fibo__fnd__agr__ctr_hasEffectiveDate,1),"t*")} 1:-s0_(X,"f"),not notEquals(s0,X,d_hasStartDate,fibo__fnd__agr__ctr_hasEffectiveDate) .

% sh:minCount 0 for bnode_096a061cf45d4ae685e16f11a0ef7a142
s1_(X,"t*"):-bnode_096a061cf45d4ae685e16f11a0ef7a142_(X,"t*") .
(C-0) {d_hasStartDate_(X,Y,"f"):d_hasStartDate_(X,Y,"t*");s2_(Y,"f"):d_hasStartDate_(X,Y,"t*"),not d_hasStartDate_(X,Y,"f")} (C-0):-s1_(X,"f"),#count {Y:d_hasStartDate_(X,Y,"t*")}=C,C>0 .
d_hasStartDate_(X,Y,"f"):-d_hasStartDate_(X,Y,"t*"),d_hasStartDate_(X,Y,"f") .
0 {s2_(Y,"t*"):d_hasStartDate_(X,Y,"t**")} 0:-s1_(X,"t*") .


% universal for bnode_096a061cf45d4ae685e16f11a0ef7a142
s3_(X,"t*"):-bnode_096a061cf45d4ae685e16f11a0ef7a142_(X,"t*") .
s4_(X,"f"):-s3_(X,"t*") .
s4_(X,"t*"):-s3_(X,"f") .
d_hasStartDate_(X,@new(s4,X,d_hasStartDate,1..1),"t"):-choose(s4,X,d_hasStartDate,1) .
choose(s4,X,d_hasStartDate,1);choose(s4,X,d_hasStartDate,0):-s4_(X,"t*") .
(C-0) {d_hasStartDate_(X,Y,"f"):d_hasStartDate_(X,Y,"t*");s5_(Y,"f"):d_hasStartDate_(X,Y,"t*"),not d_hasStartDate_(X,Y,"f")} (C-0):-s4_(X,"f"),#count {Y:d_hasStartDate_(X,Y,"t*")}=C,C>0 .
1 {s5_(Y,"t*"):d_hasStartDate_(X,Y,"t**")} 1:-s4_(X,"t*") .
s6_(X,"f"):-s5_(X,"t*") .
s6_(X,"t*"):-s5_(X,"f") .


s0_(X,"f");s1_(X,"f");s3_(X,"f"):-bnode_096a061cf45d4ae685e16f11a0ef7a142_(X,"f") .

% Interpretation Rules

d_hasStartDate_(X,Y,"t**"):-d_hasStartDate_(X,Y,"t*"),not d_hasStartDate_(X,Y,"f") .
bnode_096a061cf45d4ae685e16f11a0ef7a142_st_(X,Y,"t**"):-d_hasStartDate_(X,Y,"t**"),bnode_096a061cf45d4ae685e16f11a0ef7a142_st_(X,Y,"t*"),not bnode_096a061cf45d4ae685e16f11a0ef7a142_st_(X,Y,"f") .
fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t**"):-fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t*"),not fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"f") .

% Program Constraints

:-d_hasStartDate_(X,Y,"t"),d_hasStartDate_(X,Y,"f") .
:-s0_(X,"t*"),fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t**"),not d_hasStartDate_(X,Y,"t**") .
:-s0_(X,"t*"),d_hasStartDate_(X,Y,"t**"),not fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t**") .
:-fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t"),fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"f") .
:-s2_(X,"f") .
:-s6_(X,"f") .

% Change Set Rules

add(d_hasStartDate(X,Y)):-d_hasStartDate_(X,Y,"t**"),not d_hasStartDate(X,Y) .
del(d_hasStartDate(X,Y)):-d_hasStartDate_(X,Y,"f"),d_hasStartDate(X,Y) .
add(fibo__fnd__agr__ctr_hasEffectiveDate(X,Y)):-fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"t**"),not fibo__fnd__agr__ctr_hasEffectiveDate(X,Y) .
del(fibo__fnd__agr__ctr_hasEffectiveDate(X,Y)):-fibo__fnd__agr__ctr_hasEffectiveDate_(X,Y,"f"),fibo__fnd__agr__ctr_hasEffectiveDate(X,Y) .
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
