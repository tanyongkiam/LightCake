(* ========================================================================= *)
(* What LightCake uses of OCaml's library and Candle does not have.          *)
(* ========================================================================= *)

(* Hash tables with an equality and a hash function of their own, in place   *)
(* of the functor Hashtbl.Make.                                              *)
module Keytab = struct
  type ('k, 'v) t = Keytab of ('k -> 'k -> bool) * ('k -> int) * (int, ('k * 'v) list) Hashtbl.t
  let create eq hash n = Keytab (eq, hash, Hashtbl.create n)
  let bucket (Keytab (_, hash, tbl)) k = try Hashtbl.find tbl (hash k) with Not_found -> []
  let find (Keytab (eq, _, _) as t) k = snd (List.find (fun (k', _) -> eq k' k) (bucket t k))
  let mem (Keytab (eq, _, _) as t) k = List.exists (fun (k', _) -> eq k' k) (bucket t k)
  let replace (Keytab (eq, hash, tbl) as t) k v =
    Hashtbl.replace tbl (hash k) ((k, v) :: List.filter (fun (k', _) -> not (eq k' k)) (bucket t k))
  let fold f (Keytab (_, _, tbl)) a =
    Hashtbl.fold (fun _ l a -> List.fold_left (fun a (k, v) -> f k v a) a l) tbl a
  let length t = fold (fun _ _ n -> n + 1) t 0
end;;
