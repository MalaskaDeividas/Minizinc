% Define an array x[1..n] with values in 0..3. Add these constraints:
int: n;
array[1..n] of var 0..3: x;

%    x[1] = 0 (first element)
constraint x[1] = 0;
%    x[n] = 3 (last element)
constraint x[n] = 3;
%    For all i: x[i] + x[i+1] <= 3
constraint forall(i in 1..n-1)(
    x[i] + x[i+1] <= 3
);
%    For i divisible by 3: x[i] >= 2
constraint forall(i in 1..n)(
    if i mod 3 == 0 then x[i] >= 2 else true endif
);
%    Maximize the total sum of the array
solve maximize sum(x);
%Your output should look like this: 6 = [0, 1, 2, 0, 3]
output["\(sum(x)) = \(x))"];
