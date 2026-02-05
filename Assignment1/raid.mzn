% select a set of raiding warrior
enum WARRIOR;
WARRIOR: dummy;
enum CLAN; % the clan they belong too

int: l; % minimum raid party size
int: u; % maximum raid party size
int: m; % limit of hatreds

array[WARRIOR] of int: strength;
array[WARRIOR] of CLAN: clan;
array[CLAN,CLAN] of 0..1: hates;

var set of WARRIOR: raid;
var int: obj;
var int: hatred = sum(p1,p2 in raid where p1 < p2)(hates[clan[p1],clan[p2]]);

constraint card(raid) in l..u;
constraint hatred <= m;
constraint obj = sum(p in raid)(strength[p]);
solve maximize obj;

% use this for printing your solution to match the expected output format
output["raid = \(raid)\nobj = \(obj)"];
