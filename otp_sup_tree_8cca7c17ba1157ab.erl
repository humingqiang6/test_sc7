%% OTP Application with Supervisor Tree
%% Randomly generated file name: otp_sup_tree_8cca7c17ba1157ab.erl

-module(otp_sup_tree_8cca7c17ba1157ab).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_supervisor/0]).

%% Application start
start(_StartType, _StartArgs) ->
    start_supervisor().

%% Application stop
stop(_State) ->
    ok.

%% Function to start the supervisor
start_supervisor() ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 5,
                 period => 10},
    
    ChildSpecs = [#{id => example_worker,
                    start => {example_worker, start_link, []},
                    restart => permanent,
                    shutdown => 5000,
                    type => worker,
                    modules => [example_worker]}],
    
    supervisor:start_link({local, my_supervisor}, supervisor, {SupFlags, ChildSpecs}).