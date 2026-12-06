import LeanVerify.Correctness
namespace LeanVerify
def nyayachain_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (nyayachain_aiExecute nyayachain_aiInitNode 101 5 true).isSome = true := by decide
example : nyayachain_aiExecute nyayachain_aiInitNode 101 5 false = none := by decide
example : nyayachain_aiExecute { nyayachain_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
