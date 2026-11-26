%% SPDX-License-Identifier: Apache-2.0
-module(tattle_probe).
-export([record/1, events/0, attempt/1]).

record(Event) ->
    Previous = case get(tattle_events) of
        undefined -> [];
        Events -> Events
    end,
    put(tattle_events, [Event | Previous]),
    nil.

events() ->
    case erase(tattle_events) of
        undefined -> [];
        Events -> lists:reverse(Events)
    end.

attempt(Work) ->
    try Work() of _ -> false
    catch error:_ -> true end.
