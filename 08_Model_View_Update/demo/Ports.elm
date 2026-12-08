port module Ports exposing (main)

import Browser
import Html exposing (Html, button, div, text)
import Html.Events exposing (onClick)

port ping : String -> Cmd msg

port pong : (String -> msg) -> Sub msg

type Event
  = Clicked
  | Answered String

update : Event -> String -> ( String, Cmd Event )
update event model =
  case event of
    Clicked ->
      ( "waiting", ping "hello" )
    Answered answer ->
      ( answer, Cmd.none )

view : String -> Html Event
view model =
  div [] [ button [ onClick Clicked ] [ text "ping" ], text model ]

main : Program () String Event
main =
  Browser.element
    { init = \_ -> ( "", Cmd.none )
    , update = update
    , view = view
    , subscriptions = \_ -> pong Answered
    }
