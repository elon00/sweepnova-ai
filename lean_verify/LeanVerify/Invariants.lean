import LeanVerify.Transitions
namespace LeanVerify
def sweepnova_aiCurvePrice (supply : Nat) : Nat :=
  sweepnova_aiInitialPrice + sweepnova_aiSlope * supply
end LeanVerify
