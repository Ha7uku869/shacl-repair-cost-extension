
% Graph Data

sh_NodeShape("ex_TestShape") .
rdfs_label("ex_TestShape","Test shape") .
xsd_string("Test shape") .
sh_hasValue("ex_TestShape","Test") .
xsd_string("Test") .
sh_targetNode("ex_TestShape","Invalid String") .
xsd_string("Invalid String") .
sh_targetNode("ex_TestShape","Test") .
mf_Manifest("http://repairs.shacl.org") .
mf_entries("http://repairs.shacl.org","bnode_74aa001dde2041f3974401e8673c33cc2050") .
rdf_first("bnode_74aa001dde2041f3974401e8673c33cc2050","http://repairs.shacl.org/hasValue-001") .
rdf_rest("bnode_74aa001dde2041f3974401e8673c33cc2050","rdf_nil") .
sht_Validate("http://repairs.shacl.org/hasValue-001") .
rdfs_label("http://repairs.shacl.org/hasValue-001","Test of sh:hasValue at node shape 001") .
xsd_string("Test of sh:hasValue at node shape 001") .
mf_action("http://repairs.shacl.org/hasValue-001","bnode_74aa001dde2041f3974401e8673c33cc2051") .
sht_dataGraph("bnode_74aa001dde2041f3974401e8673c33cc2051","http://repairs.shacl.org") .
sht_shapesGraph("bnode_74aa001dde2041f3974401e8673c33cc2051","http://repairs.shacl.org") .
mf_result("http://repairs.shacl.org/hasValue-001","bnode_74aa001dde2041f3974401e8673c33cc2052") .
sh_ValidationReport("bnode_74aa001dde2041f3974401e8673c33cc2052") .
sh_conforms("bnode_74aa001dde2041f3974401e8673c33cc2052","false") .
xsd_boolean("false") .
sh_result("bnode_74aa001dde2041f3974401e8673c33cc2052","bnode_74aa001dde2041f3974401e8673c33cc2053") .
sh_ValidationResult("bnode_74aa001dde2041f3974401e8673c33cc2053") .
sh_focusNode("bnode_74aa001dde2041f3974401e8673c33cc2053","Invalid String") .
sh_resultSeverity("bnode_74aa001dde2041f3974401e8673c33cc2053","sh_Violation") .
sh_sourceConstraintComponent("bnode_74aa001dde2041f3974401e8673c33cc2053","sh_HasValueConstraintComponent") .
sh_sourceShape("bnode_74aa001dde2041f3974401e8673c33cc2053","ex_TestShape") .
mf_status("http://repairs.shacl.org/hasValue-001","sht_approved") .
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

targetNode("Invalid String",ex_TestShape) .
targetNode("Test",ex_TestShape) .

% Constants

const("Test") .

% Repair Targets

actualTarget(X,S);skipTarget(X,S):-targetNode(X,S) .
ex_TestShape_("Invalid String","t*"):-actualTarget("Invalid String",ex_TestShape) .
ex_TestShape_("Test","t*"):-actualTarget("Test",ex_TestShape) .

% Annotation Rules


% Repair Rules


% Interpretation Rules


% Program Constraints

:-ex_TestShape_(X,"t*"),X!="Test" .
:-ex_TestShape_(X,"f"),X="Test" .

% Change Set Rules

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
