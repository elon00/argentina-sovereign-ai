import LeanVerify.Correctness
namespace LeanVerify
def argentina_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (argentina_sovereign_aiExecute argentina_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : argentina_sovereign_aiExecute argentina_sovereign_aiInitNode 101 5 false = none := by decide
example : argentina_sovereign_aiExecute { argentina_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
