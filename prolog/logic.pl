one_is_false([false, true, true, true, true]).
one_is_false([true, false, true, true, true]).
one_is_false([true, true, false, true, true]).
one_is_false([true, true, true, false, true]).
one_is_false([true, true, true, true, false]).

solve_logic(Solution) :-
    Boys = [misha, maksim, lenya, dima],
    Cats = [druzhok, elisey, fantik, murlyka],
    Colors = [black, white, grey, orange],
    
    % Генерируем возможные пары (Мальчик - Котенок - Цвет)
    permutation(Cats, [C1, C2, C3, C4]),
    permutation(Colors, [Col1, Col2, Col3, Col4]),
    
    Solution = [
        (misha,  C1, Col1),
        (maksim, C2, Col2),
        (lenya,  C3, Col3),
        (dima,   C4, Col4)
    ],

    member((_, fantik, ColF), Solution), ColF \= orange,
    member((_, murlyka, ColM), Solution), ColM \= grey,
    member((_, druzhok, ColDr), Solution), ColDr \= white,
    member((_, elisey, ColE), Solution), ColE \= grey,
    ColDr \= grey,

    % 1. У Миши - черный котенок
    (Col1 == black -> U1 = true ; U1 = false),
    % 2. У Максима - Мурлыка
    (C2 == murlyka -> U2 = true ; U2 = false),
    % 3. У Лени - Елисей
    (C3 == elisey -> U3 = true ; U3 = false),
    % 4. У Димы - белый котенок
    (Col4 == white -> U4 = true ; U4 = false),
    % 5. Дима не взял Фантика
    (C4 \= fantik -> U5 = true ; U5 = false),

    % Проверяем, что ровно одно из них ложно
    one_is_false([U1, U2, U3, U4, U5]).

start_task4 :-
    solve_logic(S),
    write('Solution found:'), nl,
    display_results(S), !.

display_results([]).
display_results([(B, C, Col)|T]) :-
    format('Boy: ~w, Cat: ~w, Color: ~w~n', [B, C, Col]),
    display_results(T).