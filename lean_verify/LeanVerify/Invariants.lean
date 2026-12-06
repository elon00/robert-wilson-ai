import LeanVerify.Transitions
namespace LeanVerify
def robert_wilson_aiCurvePrice (supply : Nat) : Nat :=
  robert_wilson_aiInitialPrice + robert_wilson_aiSlope * supply
end LeanVerify
