%% OTP Supervision Tree Example
%% This file demonstrates a complete OTP supervision tree structure

-module(otp_supervision_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor Child Specification
-export([child_spec/0]).

%% API
-export([start_link/0]).

%% Internal supervisor callbacks
-export([init/1]).

%% Application callback implementations
start(_StartType, _StartArgs) ->
    start_link().

stop(_State) ->
    ok.

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define the child specifications for the supervision tree
    ChildSpecs = [
        #{id => example_worker,
          start => {example_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [example_worker]}
    ],
    % Return the supervisor specification
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.

child_spec() ->
    #{
        id => ?MODULE,
        start => {?MODULE, start_link, []},
        restart => permanent,
        shutdown => 5000,
        type => supervisor,
        modules => [?MODULE]
    }.

%% Example worker module implementation (for completeness)
-module(example_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.