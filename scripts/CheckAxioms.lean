import Lean

open Lean

private def allowedAxioms : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]

private def audit (modules : Array Name) : CoreM Bool := do
  let env ← getEnv
  let mut clean := true
  for mod in modules do
    let some idx := env.getModuleIdx? mod | throwError "Could not load module {mod}"
    let declarations := env.header.moduleData[idx.toNat]!.constNames
    for decl in declarations do
      let rejected := (← collectAxioms decl).filter fun ax => !allowedAxioms.contains ax
      unless rejected.isEmpty do
        let display := (privateToUserName? decl).getD decl
        let names := ", ".intercalate (rejected.toList.map Name.toString)
        IO.eprintln s!"{mod}: {display} depends on forbidden axioms: {names}"
        clean := false
  if clean then
    IO.println s!"Axiom check passed for {modules.size} module(s)."
  return clean

def main (args : List String) : IO UInt32 := do
  if args.isEmpty then
    IO.eprintln "Usage: lake env lean --run scripts/CheckAxioms.lean MODULE..."
    return 2
  initSearchPath (← findSysroot)
  let modules := args.toArray.map String.toName
  -- Load private proof bodies without running the submissions' environment initializers.
  let env ← importModules (modules.map ({ module := · })) {}
  let clean ← (audit modules).toIO'
    { fileName := "CheckAxioms", fileMap := default, maxHeartbeats := 0 } { env }
  return if clean then 0 else 1
