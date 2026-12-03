(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Term-level coverage audit of the early-stopping checker (z12-lazy2, B224 link 2).
   From a set of root terms, follow every constant transitively (each transparent body is unfolded once,
   as the kernel/VM would) and report
   Every (referencing body, forbidden constant) pair is reported.
   - STRICT: a reached constant that is a strict boolean/list combinator (andb, orb, List.forallb, List.existsb);
     LazyBody.sibling expands every saturated andb/orb, so in a complete lazy path none is reached;
   - ORIGINAL: a reached constant that has a checked lazy sibling (the strict original is still called somewhere).
   Each report names the constant that referenced it. Constants whose module path contains one of the
   `skip` identifiers (certificate data modules) are not entered. Opaque constants are not entered (the VM
   does not unfold them). The audit proves nothing; it is the coverage check that the lazy path is complete. *)
From Ltac2 Require Import Ltac2 Printf.
From Ltac2 Require FSet List.
From Stdlib Require List.

Ltac2 Type audit_state := { mutable seen : constant FSet.t; mutable work : (constr * string) list;
  mutable count : int; mutable opaque : int; mutable strict : int; mutable original : int }.
Ltac2 Type local_state := { mutable here : constant FSet.t }.

Ltac2 cname (c : constr) := Message.to_string (Message.of_constr c).

Ltac2 const_of c := match Constr.Unsafe.kind c with Constr.Unsafe.Constant k _ => Some k | _ => None end.

Ltac2 rec in_list k l := match l with [] => false | x :: r => if Constant.equal k x then true else in_list k r end.

Ltac2 path_has (k : constant) (skip : ident list) :=
  Ltac2.List.exist (fun i => Ltac2.List.exist (fun s => Ident.equal i s) skip) (Env.path (Std.ConstRef k)).

Ltac2 body_once c k := Std.eval_cbv
  { Std.rStrength := Std.Head; Std.rBeta := false; Std.rMatch := false; Std.rFix := false;
    Std.rCofix := false; Std.rZeta := false; Std.rDelta := false; Std.rConst := [Std.ConstRef k] } c.

Ltac2 audit (roots : constr list) (originals : constr list) (skip : string list) :=
  let strict_heads := Ltac2.List.map_filter const_of ['(@andb); '(@orb); '(@List.forallb); '(@List.existsb)] in
  let orig := Ltac2.List.fold_left (fun s c => match const_of c with Some k => FSet.add k s | None => s end)
                (FSet.empty FSet.Tags.constant_tag) originals in
  let skip := Ltac2.List.map_filter Ident.of_string skip in
  let st := { seen := FSet.empty FSet.Tags.constant_tag; work := Ltac2.List.map (fun r => (r, "<root>")) roots;
              count := 0; opaque := 0; strict := 0; original := 0 } in
  let rec loop () :=
    match st.(work) with
    | [] => ()
    | item :: rest =>
      st.(work) := rest;
      let (term, parent) := item in
      let loc := { here := FSet.empty FSet.Tags.constant_tag } in
      let report kind k c :=
        (* every (parent body, forbidden constant) pair is reported, not only the first reach of the constant *)
        if FSet.mem k (loc.(here)) then () else
        (loc.(here) := FSet.add k (loc.(here));
         if FSet.mem k (st.(seen)) then () else
           (st.(seen) := FSet.add k (st.(seen)); st.(count) := Int.add (st.(count)) 1);
         if String.equal kind "STRICT" then st.(strict) := Int.add (st.(strict)) 1
         else st.(original) := Int.add (st.(original)) 1;
         printf "%s %s from %s" kind (cname c) parent) in
      let rec scan c :=
        match Constr.Unsafe.kind c with
        | Constr.Unsafe.Constant k _ =>
          if in_list k strict_heads then report "STRICT" k c
          else if FSet.mem k orig then report "ORIGINAL" k c
          else if FSet.mem k (st.(seen)) then () else
          (st.(seen) := FSet.add k (st.(seen));
           st.(count) := Int.add (st.(count)) 1;
           if path_has k skip then ()
           else
             let b := body_once c k in
             if Constr.equal b c then st.(opaque) := Int.add (st.(opaque)) 1
             else st.(work) := (b, cname c) :: (st.(work)))
        | _ => Constr.Unsafe.iter scan c
        end in
      scan term;
      loop ()
    end in
  loop ();
  printf "AUDIT constants=%i opaque_or_primitive=%i strict=%i original=%i" (st.(count)) (st.(opaque)) (st.(strict)) (st.(original)).

(* the same audit from the current goal (a verdict statement after LazyVerdict.lazy_goal) *)
Ltac2 audit_goal (originals : constr list) (skip : string list) := audit [Control.goal ()] originals skip.
