-module(chatli_multipart_plugin_tests).

-include_lib("eunit/include/eunit.hrl").

passthrough_keeps_request_and_state_test() ->
    Req = req(#{~"content-type" => ~"application/json"}),
    ?assertEqual({ok, Req, state}, chatli_multipart_plugin:pre_request(Req, #{}, #{}, state)).

passthrough_sets_no_multipart_data_test() ->
    {ok, Req, _} = chatli_multipart_plugin:pre_request(req(#{}), #{}, #{}, undefined),
    ?assertNot(maps:is_key(multipart_data, Req)).

post_request_is_identity_test() ->
    Req = req(#{}),
    ?assertEqual({ok, Req, state}, chatli_multipart_plugin:post_request(Req, #{}, #{}, state)).

-spec req(cowboy:http_headers()) -> cowboy_req:req().
req(Headers) ->
    #{
        method => ~"POST",
        version => 'HTTP/1.1',
        scheme => ~"http",
        host => ~"localhost",
        port => 8090,
        path => ~"/",
        qs => ~"",
        headers => Headers,
        peer => {{127, 0, 0, 1}, 50000},
        sock => {{127, 0, 0, 1}, 8090},
        cert => undefined,
        ref => test,
        pid => self(),
        streamid => 1,
        has_body => false,
        body_length => 0
    }.
