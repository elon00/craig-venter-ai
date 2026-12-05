import LeanVerify.Transitions
namespace LeanVerify
def craig_venter_aiCurvePrice (supply : Nat) : Nat :=
  craig_venter_aiInitialPrice + craig_venter_aiSlope * supply
end LeanVerify
