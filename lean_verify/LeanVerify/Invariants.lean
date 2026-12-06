import LeanVerify.Transitions
namespace LeanVerify
def shen_kuo_aiCurvePrice (supply : Nat) : Nat :=
  shen_kuo_aiInitialPrice + shen_kuo_aiSlope * supply
end LeanVerify
