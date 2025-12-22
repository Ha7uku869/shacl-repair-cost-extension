
% Graph Data

fibo__fnd__agr__ctr_Contract("d_Contract_Dilemma") .
d_hasContractStatus("d_Contract_Dilemma","d_statusFulfilled") .
d_hasObligations("d_Contract_Dilemma","d_Obligation_Bad") .
d_Obligation("d_Obligation_Bad") .
d_hasState("d_Obligation_Bad","d_ViolatedState") .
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

targetNode("d_Contract_Dilemma",d_CR3_ViolationPropagation) .

% Constants

const("d_ViolatedState") .
const("d_statusViolated") .

% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_CR3_ViolationPropagation_("d_Contract_Dilemma","t*"):-actualTarget("d_Contract_Dilemma",d_CR3_ViolationPropagation) .

% Annotation Rules

d_hasContractStatus_(X,Y,"t*"):-d_hasContractStatus(X,Y) .
d_hasContractStatus_(X,Y,"t*"):-d_hasContractStatus_(X,Y,"t") .
bnode_ca4fb216e4264f43946513a8616cf79124_st_(X,Y,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79124_(X,_),d_hasContractStatus_(X,Y,"t*") .
d_hasObligations_(X,Y,"t*"):-d_hasObligations(X,Y) .
d_hasObligations_(X,Y,"t*"):-d_hasObligations_(X,Y,"t") .
d_hasState_(X,Y,"t*"):-d_hasState(X,Y) .
d_hasState_(X,Y,"t*"):-d_hasState_(X,Y,"t") .
bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,X1,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79119_(X,_),d_hasObligations_(X,X0,"t*"),d_hasState_(X0,X1,"t*") .

% Repair Rules

s0_(X,"f"):-d_CR3_ViolationPropagation_(X,"f") .
bnode_ca4fb216e4264f43946513a8616cf79124_(X,"t*"):-s0_(X,"t*") .
bnode_ca4fb216e4264f43946513a8616cf79124_(X,"f"):-s0_(X,"f") .

s1_(X,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79124_(X,"t*") .
d_hasContractStatus_(X,@new(s1,X,d_hasContractStatus,1..1),"t"):-choose(s1,X,d_hasContractStatus,1) .
choose(s1,X,d_hasContractStatus,1);choose(s1,X,d_hasContractStatus,0):-s1_(X,"t*") .
0 {d_hasContractStatus_(X,Y,"t"):const(Y)} 2:-s1_(X,"t*") .
(C-0) {d_hasContractStatus_(X,Y,"f"):d_hasContractStatus_(X,Y,"t*");s2_(Y,"f"):d_hasContractStatus_(X,Y,"t*"),not d_hasContractStatus_(X,Y,"f")} (C-0):-s1_(X,"f"),#count {Y:d_hasContractStatus_(X,Y,"t*")}=C,C>0 .
d_hasContractStatus_(X,Y,"f"):-d_hasContractStatus_(X,Y,"t*"),d_hasContractStatus_(X,Y,"f") .
1 {s2_(Y,"t*"):d_hasContractStatus_(X,Y,"t**")} 2:-s1_(X,"t*") .


% sh:minCount 0 for bnode_ca4fb216e4264f43946513a8616cf79124
s3_(X,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79124_(X,"t*") .
0 {d_hasContractStatus_(X,Y,"t"):const(Y)} 2:-s3_(X,"t*") .
(C-0) {d_hasContractStatus_(X,Y,"f"):d_hasContractStatus_(X,Y,"t*");s4_(Y,"f"):d_hasContractStatus_(X,Y,"t*"),not d_hasContractStatus_(X,Y,"f")} (C-0):-s3_(X,"f"),#count {Y:d_hasContractStatus_(X,Y,"t*")}=C,C>0 .
0 {s4_(Y,"t*"):d_hasContractStatus_(X,Y,"t**")} 2:-s3_(X,"t*") .


% universal for bnode_ca4fb216e4264f43946513a8616cf79124
s5_(X,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79124_(X,"t*") .
s6_(X,"f"):-s5_(X,"t*") .
s6_(X,"t*"):-s5_(X,"f") .
d_hasContractStatus_(X,@new(s6,X,d_hasContractStatus,1..1),"t"):-choose(s6,X,d_hasContractStatus,1) .
choose(s6,X,d_hasContractStatus,1);choose(s6,X,d_hasContractStatus,0):-s6_(X,"t*") .
0 {d_hasContractStatus_(X,Y,"t"):const(Y)} 2:-s6_(X,"t*") .
(C-0) {d_hasContractStatus_(X,Y,"f"):d_hasContractStatus_(X,Y,"t*");s7_(Y,"f"):d_hasContractStatus_(X,Y,"t*"),not d_hasContractStatus_(X,Y,"f")} (C-0):-s6_(X,"f"),#count {Y:d_hasContractStatus_(X,Y,"t*")}=C,C>0 .
1 {s7_(Y,"t*"):d_hasContractStatus_(X,Y,"t**")} 2:-s6_(X,"t*") .
s8_(X,"f"):-s7_(X,"t*") .
s8_(X,"t*"):-s7_(X,"f") .


s1_(X,"f");s3_(X,"f");s5_(X,"f"):-bnode_ca4fb216e4264f43946513a8616cf79124_(X,"f") .
s9_(X,"f"):-d_CR3_ViolationPropagation_(X,"f") .
bnode_ca4fb216e4264f43946513a8616cf79118_(X,"f"):-s9_(X,"t*") .
bnode_ca4fb216e4264f43946513a8616cf79118_(X,"t*"):-s9_(X,"f") .
bnode_ca4fb216e4264f43946513a8616cf79119_(X,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79118_(X,"t*") .
bnode_ca4fb216e4264f43946513a8616cf79119_(X,"f"):-bnode_ca4fb216e4264f43946513a8616cf79118_(X,"f") .


s10_(X,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79119_(X,"t*") .
bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,@new(s10,X,bnode_ca4fb216e4264f43946513a8616cf79119_st,1..1),"t"):-choose(s10,X,bnode_ca4fb216e4264f43946513a8616cf79119_st,1) .
choose(s10,X,bnode_ca4fb216e4264f43946513a8616cf79119_st,1);choose(s10,X,bnode_ca4fb216e4264f43946513a8616cf79119_st,0):-s10_(X,"t*") .
0 {bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t"):const(Y)} 2:-s10_(X,"t*") .
choose(bnode_ca4fb216e4264f43946513a8616cf79119_st,X,d_hasObligations,1);choose(bnode_ca4fb216e4264f43946513a8616cf79119_st,X,d_hasObligations,0):-bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t") .
d_hasObligations_(X,@new(bnode_ca4fb216e4264f43946513a8616cf79119_st,X,d_hasObligations,1),"t"):-choose(bnode_ca4fb216e4264f43946513a8616cf79119_st,X,d_hasObligations,1),bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t") .
0 {d_hasState_(X0,Y,"t")} 1:-d_hasObligations_(X,X0,"t**"),bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t") .
(C-0) {bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"f"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*");s11_(Y,"f"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*"),not bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"f")} (C-0):-s10_(X,"f"),#count {Y:bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*")}=C,C>0 .
d_hasObligations_(X,X0,"f");d_hasState_(X0,X1,"f"):-d_hasObligations_(X,X0,"t*"),d_hasState_(X0,X1,"t*"),bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,X1,"f") .
1 {s11_(Y,"t*"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t**")} 2:-s10_(X,"t*") .


% sh:minCount 0 for bnode_ca4fb216e4264f43946513a8616cf79119
s12_(X,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79119_(X,"t*") .
0 {bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t"):const(Y)} 2:-s12_(X,"t*") .
(C-0) {bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"f"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*");s13_(Y,"f"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*"),not bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"f")} (C-0):-s12_(X,"f"),#count {Y:bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*")}=C,C>0 .
0 {s13_(Y,"t*"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t**")} 2:-s12_(X,"t*") .


% universal for bnode_ca4fb216e4264f43946513a8616cf79119
s14_(X,"t*"):-bnode_ca4fb216e4264f43946513a8616cf79119_(X,"t*") .
s15_(X,"f"):-s14_(X,"t*") .
s15_(X,"t*"):-s14_(X,"f") .
bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,@new(s15,X,bnode_ca4fb216e4264f43946513a8616cf79119_st,1..1),"t"):-choose(s15,X,bnode_ca4fb216e4264f43946513a8616cf79119_st,1) .
choose(s15,X,bnode_ca4fb216e4264f43946513a8616cf79119_st,1);choose(s15,X,bnode_ca4fb216e4264f43946513a8616cf79119_st,0):-s15_(X,"t*") .
0 {bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t"):const(Y)} 2:-s15_(X,"t*") .
(C-0) {bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"f"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*");s16_(Y,"f"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*"),not bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"f")} (C-0):-s15_(X,"f"),#count {Y:bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t*")}=C,C>0 .
1 {s16_(Y,"t*"):bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t**")} 2:-s15_(X,"t*") .
s17_(X,"f"):-s16_(X,"t*") .
s17_(X,"t*"):-s16_(X,"f") .


s10_(X,"f");s12_(X,"f");s14_(X,"f"):-bnode_ca4fb216e4264f43946513a8616cf79119_(X,"f") .
s0_(X,"t*");s9_(X,"t*"):-d_CR3_ViolationPropagation_(X,"t*") .

% Interpretation Rules

d_hasContractStatus_(X,Y,"t**"):-d_hasContractStatus_(X,Y,"t*"),not d_hasContractStatus_(X,Y,"f") .
bnode_ca4fb216e4264f43946513a8616cf79124_st_(X,Y,"t**"):-d_hasContractStatus_(X,Y,"t**"),bnode_ca4fb216e4264f43946513a8616cf79124_st_(X,Y,"t*"),not bnode_ca4fb216e4264f43946513a8616cf79124_st_(X,Y,"f") .
d_hasObligations_(X,Y,"t**"):-d_hasObligations_(X,Y,"t*"),not d_hasObligations_(X,Y,"f") .
d_hasState_(X,Y,"t**"):-d_hasState_(X,Y,"t*"),not d_hasState_(X,Y,"f") .
bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,X1,"t**"):-bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,X1,"t*"),not bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,X1,"f"),d_hasObligations_(X,X0,"t**"),d_hasState_(X0,X1,"t**") .

% Program Constraints

:-d_hasContractStatus_(X,Y,"t"),d_hasContractStatus_(X,Y,"f") .
:-s2_(X,"t*"),X!="d_statusViolated" .
:-s2_(X,"f"),X="d_statusViolated" .
:-s4_(X,"f") .
:-s8_(X,"f") .
:-d_hasObligations_(X,Y,"t"),d_hasObligations_(X,Y,"f") .
:-d_hasState_(X,Y,"t"),d_hasState_(X,Y,"f") .
:-bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t"),bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"f") .
:-s11_(X,"t*"),X!="d_ViolatedState" .
:-s11_(X,"f"),X="d_ViolatedState" .
:-s13_(X,"f") .
:-s17_(X,"f") .

% Change Set Rules

add(d_hasContractStatus(X,Y)):-d_hasContractStatus_(X,Y,"t**"),not d_hasContractStatus(X,Y) .
del(d_hasContractStatus(X,Y)):-d_hasContractStatus_(X,Y,"f"),d_hasContractStatus(X,Y) .
#minimize { 1@1,X,Y: d_hasContractStatus_(X,Y,"t"), const(Y) } .
add(d_hasObligations(X,Y)):-d_hasObligations_(X,Y,"t**"),not d_hasObligations(X,Y) .
del(d_hasObligations(X,Y)):-d_hasObligations_(X,Y,"f"),d_hasObligations(X,Y) .
add(d_hasState(X,Y)):-d_hasState_(X,Y,"t**"),not d_hasState(X,Y) .
del(d_hasState(X,Y)):-d_hasState_(X,Y,"f"),d_hasState(X,Y) .
#minimize { 1@1,X,Y: bnode_ca4fb216e4264f43946513a8616cf79119_st_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 100@2,A: add(A); 1@2,D: del(D) } .
#minimize { 1@4,X,S: skipTarget(X,S) } .

% Repair Strategy Rules

#minimize { 1@3,X,Y: del(d_hasObligations(X,Y)) } .
#minimize { 1@3,X: del(d_hasContractStatus(X,"d_statusFulfilled")) } .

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
