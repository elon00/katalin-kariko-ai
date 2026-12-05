import LeanVerify.Correctness
namespace LeanVerify
def katalin_kariko_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (katalin_kariko_aiDisburse katalin_kariko_aiInitReserve 7 200).isSome = true := by decide
example : katalin_kariko_aiDisburse katalin_kariko_aiInitReserve 9 200 = none := by decide
example : katalin_kariko_aiDisburse katalin_kariko_aiInitReserve 7 600 = none := by decide
end LeanVerify
