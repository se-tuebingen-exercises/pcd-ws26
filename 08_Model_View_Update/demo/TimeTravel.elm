module TimeTravel exposing (main)

import Browser
import Html exposing (Html, button, div, input, text)
import Html.Attributes exposing (value)
import Html.Events exposing (onClick, onInput)

type alias Model =
  { count : Int, name : String }

init : Model
init =
  { count = 0, name = "" }

type Event
  = Increment
  | Decrement
  | Rename String

update : Event -> Model -> Model
update event model =
  case event of
    Increment ->
      { model | count = model.count + 1 }
    Decrement ->
      { model | count = model.count - 1 }
    Rename name ->
      { model | name = name }

view : Model -> Html Event
view model =
  div []
    [ button [ onClick Decrement ] [ text "-" ]
    , text (String.fromInt model.count)
    , button [ onClick Increment ] [ text "+" ]
    , input [ value model.name, onInput Rename ] []
    , text model.name
    ]

main =
  Browser.sandbox { init = init, update = update, view = view }
