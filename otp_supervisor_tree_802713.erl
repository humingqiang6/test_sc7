%% OTP Application with Supervisor Tree
%% Randomly named file as requested

-module(otp_supervisor_tree_802713).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

%% Start the supervisor
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Define the supervisor initialization
init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    ChildSpecs = [#{id => my_worker,
                    start => {my_worker, start_link, []},
                    restart => permanent,
                    shutdown => 5000,
                    type => worker,
                    modules => [my_worker]}],
    {ok, {SupFlags, ChildSpecs}}.

%% Additional helper functions can be added here if needed