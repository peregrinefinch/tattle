%% SPDX-License-Identifier: Apache-2.0
-module(tattle_ffi).
-export([deliver/1, span/3]).

deliver(Work) ->
    try Work() of
        _ -> true
    catch
        _:_ -> false
    end.

span(Work, Stop, Fail) ->
    Started = erlang:monotonic_time(microsecond),
    try Work() of
        Value ->
            Stop(elapsed(Started)),
            Value
    catch
        Kind:Reason:Stack ->
            Fail(atom_to_binary(Kind), elapsed(Started)),
            erlang:raise(Kind, Reason, Stack)
    end.

elapsed(Started) ->
    erlang:monotonic_time(microsecond) - Started.
