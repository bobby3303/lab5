cnt([], 0).

cnt([H|T], Count) :-
    H \= 0,
    cnt(T, TailCount),
    Count is TailCount + 1.

cnt([0|T], Count) :-
    cnt(T, Count).

start :-
    write('Enter a list (e.g., [1, 0, 2, 0, 3].): '),
	nl,
    read(List),
    cnt(List, Res),
    write('Number of non-zero elements: '), 
	write(Res), 
	nl,
    !.