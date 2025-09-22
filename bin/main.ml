open! Core
open! Bonsai_web
open Bonsai.Let_syntax
open Vdom

(* type model = int *)
type action = | Increment | Decrement

let update _ model = function
  | Increment -> model + 1
  | Decrement -> model - 1 ;;

let view model inject = let%arr model and inject in
  let button text action = Node.button
      ~attrs:[ Attr.on_click (fun _ -> inject action) ]
      [ Node.text text ]
  in Node.div [
      button "-1" Decrement;
      Node.textf "%d" model;
      button "+1" Increment ] ;;

let counter (graph : Bonsai.graph) =
  let state, inject = Bonsai.state_machine
      graph
      ~default_model:0
      ~apply_action:update
  in view state inject ;;

let () = Bonsai_web.Start.start counter
