%%%-------------------------------------------------------------------
%% @doc nova_admin public API
%% @end
%%%-------------------------------------------------------------------

-module(chatli_app).

-behaviour(application).

%% Application callbacks
-export([start/2, prep_stop/1, stop/1]).

%%====================================================================
%% API
%%====================================================================

start(_StartType, _StartArgs) ->
    {ok, _} = kura_migrator:migrate(chatli_repo),
    chatli_sup:start_link().

%% OTP stops chatli before nova, so without this its tree is gone while Nova still
%% accepts requests. Only on node shutdown: `nova:drain/0` leaves the listeners
%% stopped, which would break a suite that stops and restarts chatli.
-spec prep_stop(term()) -> term().
prep_stop(State) ->
    case init:get_status() of
        {stopping, _} -> ok = nova:drain();
        _ -> ok
    end,
    State.

%%--------------------------------------------------------------------
stop(_State) ->
    ok.

%%====================================================================
%% Internal functions
%%====================================================================
