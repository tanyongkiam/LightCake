(* ========================================================================= *)
(* The CakeML proof kit: load this first (after setting the load path).     *)
(* ========================================================================= *)

needs "kit/fresh.ml";;
needs "kit/parse.ml";;
needs "kit/datatype.ml";;
needs "kit/simp.ml";;
(* Upstream: only the needs lines; see kit_file in kit/simp.ml.              *)
kit_file "kit/tactics.ml";;
needs "kit/tactics.ml";;
kit_file "kit/pmatch.ml";;
needs "kit/pmatch.ml";;
kit_file "kit/recursion.ml";;
needs "kit/recursion.ml";;
kit_file "kit/define.ml";;
needs "kit/define.ml";;
kit_file "kit/record.ml";;
needs "kit/record.ml";;
kit_file "kit/print.ml";;
needs "kit/print.ml";;
kit_file_end ();;
