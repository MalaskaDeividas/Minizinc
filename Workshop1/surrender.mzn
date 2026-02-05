% select a set of trade negotiation party
enum NEGOTIATOR;
NEGOTIATOR: dummy; 

int: l; % minimum party size
int: u; % maximum party size
int: m; % minimum joint ability

array[NEGOTIATOR] of int: honor;
array[NEGOTIATOR,NEGOTIATOR] of int: joint;

var set of NEGOTIATOR: party;
var int: obj;
var int: total_strength = sum(p1, p2 in party where p1 < p2)(joint[p1,p2]);

constraint card(party) >= l /\ card(party) <= u;
constraint total_strength >= m;
constraint obj = min([honor[p] | p in party]);
solve maximize obj;

output["party = \(party);\n", 
        "obj = \(obj);\n",
        "total strength = \(total_strength)"];


