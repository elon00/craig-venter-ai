import LeanVerify.Correctness
namespace LeanVerify
def craig_venter_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (craig_venter_aiDisburse craig_venter_aiInitReserve 7 200).isSome = true := by decide
example : craig_venter_aiDisburse craig_venter_aiInitReserve 9 200 = none := by decide
example : craig_venter_aiDisburse craig_venter_aiInitReserve 7 600 = none := by decide
end LeanVerify
