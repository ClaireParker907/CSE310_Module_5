-module(calculator).
%% Exporting functions to make them accessible outside this file
-export([start/0, calculate/3, format_result/1, run_tests/0]).

%% ===================================================================
%% Core Calculation Engine
%% ===================================================================

%% Demonstrates: Pattern Matching in function parameters and Guards.
%% The 'when' keyword ensures we don't divide by zero, preventing program crashes.

calculate(add, X, Y) -> 
    {ok, X + Y};

calculate(subtract, X, Y) -> 
    {ok, X - Y};

calculate(multiply, X, Y) -> 
    {ok, X * Y};

calculate(divide, _X, 0) -> 
    {error, divide_by_zero};

calculate(divide, X, Y) when Y /= 0 -> 
    {ok, X / Y};

%% Fallback pattern match if an invalid operator atom is provided
calculate(InvalidOp, _X, _Y) -> 
    {error, {unknown_operator, InvalidOp}}.


%% ===================================================================
%% Output and Formatting 
%% ===================================================================

%% Demonstrates: The 'case' statement (Stretch Challenge) and 'io:format'.
%% This function takes the tuple result from 'calculate' and uses control flow
%% to gracefully handle successful operations versus distinct error cases.

format_result(ResultTuple) ->
    case ResultTuple of
        {ok, Value} ->
            io:format("Success! The result of your operation is: ~p~n", [Value]),
            Value;  % Returns the raw value

        {error, divide_by_zero} ->
            io:format("Math Error: Cannot divide a number by zero.~n"),
            0;      % Returns a safe default value

        {error, {unknown_operator, Op}} ->
            io:format("Input Error: '~p' is not a supported operation.~n", [Op]),
            0
    end.


%% ===================================================================
%% Application Entry Points & Test Suite
%% ===================================================================

%% A simple interactive helper function that acts as a default main entry point.
start() ->
    io:format("--- Erlang Functional Calculator Module Loaded ---~n"),
    io:format("Usage: calculator:calculate(Operator, Num1, Num2).~n"),
    io:format("Supported operators: add, subtract, multiply, divide~n").

%% Demonstrates: Lists and Higher-Order Functions (lists:map / Lambda).
%% This runs an automated test pipeline through our code to show off 
%% processing multiple elements at once using native functional paradigms.

run_tests() ->
    io:format("~n=== Running Automated Calculator Tests ===~n"),
    
    %% A list of test cases represented as tuples: {Operator, Num1, Num2}
    TestCases = [
        {add, 10, 5},
        {subtract, 20, 4},
        {multiply, 6, 7},
        {divide, 100, 4},
        {divide, 50, 0},      % Will trigger division guard match
        {power, 2, 3}         % Will trigger the unknown operator match
    ],

    %% Lambda Function: Defines an anonymous operation inline
    TestRunner = fun({Op, X, Y}) ->
        io:format("Evaluating: ~p (~p, ~p) -> ", [Op, X, Y]),
        Result = calculate(Op, X, Y),
        format_result(Result)
    end,

    %% Map the lambda function across our collection list
    lists:map(TestRunner, TestCases),
    io:format("=== All Tests Completed ===~n").