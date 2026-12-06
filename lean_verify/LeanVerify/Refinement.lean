import LeanVerify.Correctness
namespace LeanVerify
def sweepnova_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (sweepnova_aiDisburse sweepnova_aiInitReserve 7 200).isSome = true := by decide
example : sweepnova_aiDisburse sweepnova_aiInitReserve 9 200 = none := by decide
example : sweepnova_aiDisburse sweepnova_aiInitReserve 7 600 = none := by decide
end LeanVerify
