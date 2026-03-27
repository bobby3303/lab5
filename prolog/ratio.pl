sum_digits(0, 0) :- !.
sum_digits(N, Sum) :-
    N > 0,
    LastDigit is N mod 10,
    Rest is N // 10,
    sum_digits(Rest, PartialSum),
    Sum is PartialSum + LastDigit.
	
calculate_ratio(N, Ratio) :-
    sum_digits(N, S),
    S > 0, 
    Ratio is N / S.

start :-
    write('Enter a 3-digit number: '),
    read(N),
    write('Sum of digits: '), 
	sum_digits(N, S), 
	write(S), 
	nl,
	calculate_ratio(N, Res), 
    write('Ratio: '), 
	write(Res), 
	nl,
    !.
start :-
    write('Error: maybe zero division'), nl.