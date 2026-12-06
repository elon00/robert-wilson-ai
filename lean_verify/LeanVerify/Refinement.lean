import LeanVerify.Correctness
namespace LeanVerify
def robert_wilson_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (robert_wilson_aiDisburse robert_wilson_aiInitReserve 7 200).isSome = true := by decide
example : robert_wilson_aiDisburse robert_wilson_aiInitReserve 9 200 = none := by decide
example : robert_wilson_aiDisburse robert_wilson_aiInitReserve 7 600 = none := by decide
end LeanVerify
