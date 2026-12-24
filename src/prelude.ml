(* ========================================================================= *)
(* Prelude of the CakeML port: the load path, the HOL Light libraries, and   *)
(* the proof kit.  Every file of the port can then be loaded with needs.     *)
(* ========================================================================= *)

(* Upstream: Filename.concat (Sys.getcwd()) "src". Candle runs in its own    *)
(* directory: the folder src is the one this file is found in.               *)
let cakeml_src_dir =
  let f = file_on_path (!load_path) "src/prelude.ml" in
  String.sub f 0 (String.length f - String.length "/prelude.ml");;

if not (mem cakeml_src_dir (!load_path))
then load_path := cakeml_src_dir :: (!load_path);;

needs "candle_ocaml.ml";;

(* MESON reports its search ("0..0..4..solved at 17") through remark, which *)
(* prints only when verbose is set                                          *)
verbose := false;;

needs "Library/words.ml";;
needs "Library/rstc.ml";;
needs "Library/iter.ml";;

prioritize_num();;

type_invention_error := true;;

needs "kit/kit.ml";;
