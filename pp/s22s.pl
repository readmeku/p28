
% Student Marks Program in Prolog

% Facts: marks(Student, Math, Science, English).
marks(john, 75, 80, 90).
marks(mary, 60, 70, 65).
marks(peter, 85, 78, 92).
marks(linda, 50, 55, 60).

% --------------------------------
% 1. Total Marks
% --------------------------------
total_marks(Student, Total) :-
    marks(Student, M1, M2, M3),
    Total is M1 + M2 + M3,
    write('The total mark of '), write(Student),
    write(' is '), write(Total), nl.

% --------------------------------
% 2. Average Marks
% --------------------------------
average_marks(Student, Avg) :-
    total_marks(Student, Total),
    Avg is Total / 3,
    write('The average mark of '), write(Student),
    write(' is '), write(Avg), nl.

% --------------------------------
% 3. Maximum Mark
% --------------------------------
max_mark(Student, Max) :-
    marks(Student, M1, M2, M3),
    Temp is max(M1, M2),
    Max is max(Temp, M3),
    write('The maximum mark of '), write(Student),
    write(' is '), write(Max), nl.

% --------------------------------
% 4. Pass or Fail (if-else)
% --------------------------------
result(Student) :-
    average_marks(Student, Avg),
    ( Avg >= 50 ->
        write(Student), write(' has Passed'), nl
    ;
        write(Student), write(' has Failed'), nl
    ).

% --------------------------------
% 5. Subject with Highest Mark (if-else chain)
% --------------------------------
max_subject(Student) :-
    marks(Student, M1, M2, M3),
    ( M1 >= M2, M1 >= M3 ->
        write(Student), write(' scored highest in Math: '), write(M1), nl
    ; M2 >= M1, M2 >= M3 ->
        write(Student), write(' scored highest in Science: '), write(M2), nl
    ;
        write(Student), write(' scored highest in English: '), write(M3), nl
    ).

% --------------------------------
% 6. Show All Results for All Students
% --------------------------------
show_all_results :-
    marks(Student, _, _, _),
    total_marks(Student, _),
    average_marks(Student, _),
    max_mark(Student, _),
    result(Student),
    max_subject(Student),
    nl, fail.
show_all_results.


































%?- total_marks(john, T).
%?- average_marks(mary, A).
%?- max_mark(peter, M).
%?- result(linda).
%?- max_subject(john).
%- show_all_results.
