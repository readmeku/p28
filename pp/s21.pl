% -----------------------------
% Prolog List Operations
% -----------------------------

% 1. Maximum element in a list
max_list([X], X).
max_list([H|T], M) :-
    max_list(T, M1),
    (H > M1 -> M = H ; M = M1).

% 2. Minimum element in a list
min_list([X], X).
min_list([H|T], M) :-
    min_list(T, M1),
    (H < M1 -> M = H ; M = M1).

% 3. Reverse a list
reverse_list([], []).
reverse_list([H|T], Rev) :-
    reverse_list(T, RevT),
    append(RevT, [H], Rev).

% 4. Nth element of a list
% nth_element(List, N, Element).
nth_element([H|_], 1, H).
nth_element([_|T], N, Elem) :-
    N > 1,
    N1 is N - 1,
    nth_element(T, N1, Elem).

% 5. Remove an element from a list
% remove_element(Element, List, Result).
remove_element(_, [], []).
remove_element(X, [X|T], R) :-
    remove_element(X, T, R).
remove_element(X, [H|T], [H|R]) :-
    X \= H,
    remove_element(X, T, R).

% 6. Length of a list
list_length([], 0).
list_length([_|T], L) :-
    list_length(T, L1),
    L is L1 + 1.






















/*?- max_list([5,7,2,9,3], M).
M = 9.

?- min_list([5,7,2,9,3], M).
M = 2.

?- reverse_list([1,2,3,4], R).
R = [4,3,2,1].

?- nth_element([10,20,30,40], 3, X).
X = 30.

?- remove_element(3, [1,2,3,4,3,5], R).
R = [1,2,4,5].

?- list_length([a,b,c,d,e], N).
N = 5*/