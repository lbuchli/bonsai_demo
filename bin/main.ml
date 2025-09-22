open! Core
open! Bonsai_web
open Bonsai.Let_syntax
open Vdom

type model = int

type action = | Increment | Decrement

let update (_ : _ Bonsai.Apply_action_context.t) (model : model) = function
  | Increment -> model + 1
  | Decrement -> model - 1 ;;

let view state inject = let%arr state and inject in
  let button text action =
    Node.button ~attrs:[ Attr.on_click (fun _ -> inject action) ] [ Node.text text ]
  in Node.div [ button "-1" Decrement; Node.textf "%d" state; button "+1" Increment ]

let counter (graph : Bonsai.graph) =
  let state, inject = Bonsai.state_machine graph ~default_model:0 ~apply_action:update
  in view state inject ;;

let () = Bonsai_web.Start.start counter
