import LeanVerify.Correctness
namespace LeanVerify
def carl_friedrich_gauss_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (carl_friedrich_gauss_aiDisburse carl_friedrich_gauss_aiInitReserve 7 200).isSome = true := by decide
example : carl_friedrich_gauss_aiDisburse carl_friedrich_gauss_aiInitReserve 9 200 = none := by decide
example : carl_friedrich_gauss_aiDisburse carl_friedrich_gauss_aiInitReserve 7 600 = none := by decide
end LeanVerify
