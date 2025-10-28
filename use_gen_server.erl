-module(use_gen_server).
-export([start/0]).

start() ->
    % Start the gen_server with initial state
    {ok, Pid} = simple_state_server:start_link("Initial State"),
    
    % Get current state
    {ok, CurrentState} = simple_state_server:get_state(Pid),
    io:format("Current state: ~p~n", [CurrentState]),
    
    % Update state
    simple_state_server:update_state(Pid, "Updated State"),
    
    % Get updated state
    {ok, UpdatedState} = simple_state_server:get_state(Pid),
    io:format("Updated state: ~p~n", [UpdatedState]),
    
    % Generate a random filename
    RandomSuffix = integer_to_list(rand:uniform(1000000)),
    FileName = "state_file_" ++ RandomSuffix ++ ".txt",
    
    % Save state to file with random name
    ok = file:write_file(FileName, UpdatedState),
    io:format("State saved to file: ~s~n", [FileName]),
    
    % Stop the server
    simple_state_server:stop(Pid),
    io:format("Server stopped.~n").