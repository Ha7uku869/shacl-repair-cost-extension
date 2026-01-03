
% Graph Data

d_Contract("d_Contract_Incomplete") .
d_hasStatus("d_Contract_Incomplete","d_Active") .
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

targetNode("d_Contract_Incomplete",d_CR14_ActiveRequiresParty) .

% Constants

const("d_Active") .

% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
d_CR14_ActiveRequiresParty_("d_Contract_Incomplete","t*"):-actualTarget("d_Contract_Incomplete",d_CR14_ActiveRequiresParty) .

% Annotation Rules

d_hasStatus_(X,Y,"t*"):-d_hasStatus(X,Y) .
d_hasStatus_(X,Y,"t*"):-d_hasStatus_(X,Y,"t") .
bnode_9f909828c3544a26bad3757987a0c06a20_st_(X,Y,"t*"):-bnode_9f909828c3544a26bad3757987a0c06a20_(X,_),d_hasStatus_(X,Y,"t*") .
d_hasParty_(X,Y,"t*"):-d_hasParty(X,Y) .
d_hasParty_(X,Y,"t*"):-d_hasParty_(X,Y,"t") .
bnode_9f909828c3544a26bad3757987a0c06a16_st_(X,Y,"t*"):-bnode_9f909828c3544a26bad3757987a0c06a16_(X,_),d_hasParty_(X,Y,"t*") .

% Repair Rules

s0_(X,"f"):-d_CR14_ActiveRequiresParty_(X,"f") .
bnode_9f909828c3544a26bad3757987a0c06a19_(X,"f"):-s0_(X,"t*") .
bnode_9f909828c3544a26bad3757987a0c06a19_(X,"t*"):-s0_(X,"f") .
bnode_9f909828c3544a26bad3757987a0c06a20_(X,"t*"):-bnode_9f909828c3544a26bad3757987a0c06a19_(X,"t*") .
bnode_9f909828c3544a26bad3757987a0c06a20_(X,"f"):-bnode_9f909828c3544a26bad3757987a0c06a19_(X,"f") .

s1_(X,"t*"):-bnode_9f909828c3544a26bad3757987a0c06a20_(X,"t*") .
d_hasStatus_(X,@new(s1,X,d_hasStatus,1..1),"t"):-choose(s1,X,d_hasStatus,1) .
choose(s1,X,d_hasStatus,1);choose(s1,X,d_hasStatus,0):-s1_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 1:-s1_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s2_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s1_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
d_hasStatus_(X,Y,"f"):-d_hasStatus_(X,Y,"t*"),d_hasStatus_(X,Y,"f") .
1 {s2_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 1:-s1_(X,"t*") .


% sh:minCount 0 for bnode_9f909828c3544a26bad3757987a0c06a20
s3_(X,"t*"):-bnode_9f909828c3544a26bad3757987a0c06a20_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 1:-s3_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s4_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s3_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
0 {s4_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 1:-s3_(X,"t*") .


% universal for bnode_9f909828c3544a26bad3757987a0c06a20
s5_(X,"t*"):-bnode_9f909828c3544a26bad3757987a0c06a20_(X,"t*") .
s6_(X,"f"):-s5_(X,"t*") .
s6_(X,"t*"):-s5_(X,"f") .
d_hasStatus_(X,@new(s6,X,d_hasStatus,1..1),"t"):-choose(s6,X,d_hasStatus,1) .
choose(s6,X,d_hasStatus,1);choose(s6,X,d_hasStatus,0):-s6_(X,"t*") .
0 {d_hasStatus_(X,Y,"t"):const(Y)} 1:-s6_(X,"t*") .
(C-0) {d_hasStatus_(X,Y,"f"):d_hasStatus_(X,Y,"t*");s7_(Y,"f"):d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f")} (C-0):-s6_(X,"f"),#count {Y:d_hasStatus_(X,Y,"t*")}=C,C>0 .
1 {s7_(Y,"t*"):d_hasStatus_(X,Y,"t**")} 1:-s6_(X,"t*") .
s8_(X,"f"):-s7_(X,"t*") .
s8_(X,"t*"):-s7_(X,"f") .


s1_(X,"f");s3_(X,"f");s5_(X,"f"):-bnode_9f909828c3544a26bad3757987a0c06a20_(X,"f") .
s9_(X,"f"):-d_CR14_ActiveRequiresParty_(X,"f") .
bnode_9f909828c3544a26bad3757987a0c06a16_(X,"t*"):-s9_(X,"t*") .
bnode_9f909828c3544a26bad3757987a0c06a16_(X,"f"):-s9_(X,"f") .

% sh:minCount 1 for bnode_9f909828c3544a26bad3757987a0c06a16
s10_(X,"t*"):-bnode_9f909828c3544a26bad3757987a0c06a16_(X,"t*") .
d_hasParty_(X,@new(s10,X,d_hasParty,1..1),"t"):-choose(s10,X,d_hasParty,1) .
choose(s10,X,d_hasParty,1);choose(s10,X,d_hasParty,0):-s10_(X,"t*") .
0 {d_hasParty_(X,Y,"t"):const(Y)} 1:-s10_(X,"t*") .
(C-0) {d_hasParty_(X,Y,"f"):d_hasParty_(X,Y,"t*");s11_(Y,"f"):d_hasParty_(X,Y,"t*"),not d_hasParty_(X,Y,"f")} (C-0):-s10_(X,"f"),#count {Y:d_hasParty_(X,Y,"t*")}=C,C>0 .
d_hasParty_(X,Y,"f"):-d_hasParty_(X,Y,"t*"),d_hasParty_(X,Y,"f") .
1 {s11_(Y,"t*"):d_hasParty_(X,Y,"t**")} 1:-s10_(X,"t*") .


% universal for bnode_9f909828c3544a26bad3757987a0c06a16
s12_(X,"t*"):-bnode_9f909828c3544a26bad3757987a0c06a16_(X,"t*") .
s13_(X,"f"):-s12_(X,"t*") .
s13_(X,"t*"):-s12_(X,"f") .
d_hasParty_(X,@new(s13,X,d_hasParty,1..1),"t"):-choose(s13,X,d_hasParty,1) .
choose(s13,X,d_hasParty,1);choose(s13,X,d_hasParty,0):-s13_(X,"t*") .
0 {d_hasParty_(X,Y,"t"):const(Y)} 1:-s13_(X,"t*") .
(C-0) {d_hasParty_(X,Y,"f"):d_hasParty_(X,Y,"t*");s14_(Y,"f"):d_hasParty_(X,Y,"t*"),not d_hasParty_(X,Y,"f")} (C-0):-s13_(X,"f"),#count {Y:d_hasParty_(X,Y,"t*")}=C,C>0 .
1 {s14_(Y,"t*"):d_hasParty_(X,Y,"t**")} 1:-s13_(X,"t*") .
s15_(X,"f"):-s14_(X,"t*") .
s15_(X,"t*"):-s14_(X,"f") .


s10_(X,"f");s12_(X,"f"):-bnode_9f909828c3544a26bad3757987a0c06a16_(X,"f") .
s0_(X,"t*");s9_(X,"t*"):-d_CR14_ActiveRequiresParty_(X,"t*") .

% Interpretation Rules

d_hasStatus_(X,Y,"t**"):-d_hasStatus_(X,Y,"t*"),not d_hasStatus_(X,Y,"f") .
bnode_9f909828c3544a26bad3757987a0c06a20_st_(X,Y,"t**"):-d_hasStatus_(X,Y,"t**"),bnode_9f909828c3544a26bad3757987a0c06a20_st_(X,Y,"t*"),not bnode_9f909828c3544a26bad3757987a0c06a20_st_(X,Y,"f") .
d_hasParty_(X,Y,"t**"):-d_hasParty_(X,Y,"t*"),not d_hasParty_(X,Y,"f") .
bnode_9f909828c3544a26bad3757987a0c06a16_st_(X,Y,"t**"):-d_hasParty_(X,Y,"t**"),bnode_9f909828c3544a26bad3757987a0c06a16_st_(X,Y,"t*"),not bnode_9f909828c3544a26bad3757987a0c06a16_st_(X,Y,"f") .

% Program Constraints

:-d_hasStatus_(X,Y,"t"),d_hasStatus_(X,Y,"f") .
:-s2_(X,"t*"),X!="d_Active" .
:-s2_(X,"f"),X="d_Active" .
:-s4_(X,"f") .
:-s8_(X,"f") .
:-d_hasParty_(X,Y,"t"),d_hasParty_(X,Y,"f") .
:-s11_(X,"f") .
:-s15_(X,"f") .

% Change Set Rules

add(d_hasStatus(X,Y)):-d_hasStatus_(X,Y,"t**"),not d_hasStatus(X,Y) .
del(d_hasStatus(X,Y)):-d_hasStatus_(X,Y,"f"),d_hasStatus(X,Y) .
#minimize { 1@1,X,Y: d_hasStatus_(X,Y,"t"), const(Y) } .
add(d_hasParty(X,Y)):-d_hasParty_(X,Y,"t**"),not d_hasParty(X,Y) .
del(d_hasParty(X,Y)):-d_hasParty_(X,Y,"f"),d_hasParty(X,Y) .
#minimize { 1@1,X,Y: d_hasParty_(X,Y,"t"), const(Y) } .
% Get optimal models: --opt-mode=optN -n 100 --quiet=1 -t 3
% Change the scores of add and del to prioritize additions or deletions
#minimize { 100@2,A: add(A); 1@2,D: del(D) } .
#minimize { 1@4,X,S: skipTarget(X,S) } .

% Repair Strategy Rules

#minimize { 1@3,X,Y: del(d_hasStatus(X,Y)) } .
#minimize { 1@3,X,Y: add(d_hasParty(X,Y)) } .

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
