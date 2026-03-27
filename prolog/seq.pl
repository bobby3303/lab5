intersec([], _, []).

intersec([H|T], B, [H|Res]) :-
    member(H, B), !,
    intersec(T, B, Res).
	
intersec([_|T], B, Res) :-
    intersec(T, B, Res).
	

union([], B, B).

union([H|T], B, Res) :-
    member(H, B), !,
    union(T, B, Res).
	
union([H|T], B, [H|Res]) :-
    union(T, B, Res).
	

equal_sets(A, B) :-
    subset(A, B),
    subset(B, A).

subset([], _).
subset([H|T], B) :-
    member(H, B),
    subset(T, B).
	
	
setify([], []).

setify([H|T], Res) :-
    member(H, T), !,
    setify(T, Res).
	
setify([H|T], [H|Res]) :-
    setify(T, Res).



prove_law(InA, InB, InC) :-
    setify(InA, A),
    setify(InB, B),
    setify(InC, C),

    intersec(B, C, BC),
    union(A, BC, LeftPart),
    
    union(A, B, AB),
    union(A, C, AC),
    intersec(AB, AC, RightPart),
    
    nl, write('Left side result: '), write(LeftPart),
    nl, write('Right side result: '), write(RightPart),
    nl,
    (equal_sets(LeftPart, RightPart) -> 
        write('Law is PROVED!') ; 
        write('Law is FAILED!')
    ), nl.
	
	
start :-
    nl, write('II Distributive Law Prover'), nl,
    write('Law: A U (B ^ C) = (A U B) ^ (A U C)'), nl, nl,
    
    write('Enter Set A (e.g. [1, 2].): '),
	nl,
	read(InA),
    write('Enter Set B (e.g. [2, 3].): '), 
	nl,
	read(InB),
    write('Enter Set C (e.g. [3, 4].): '),
	nl,
	read(InC),
    
    prove_law(InA, InB, InC).