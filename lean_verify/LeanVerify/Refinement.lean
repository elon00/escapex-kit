import LeanVerify.Correctness
namespace LeanVerify
def escapex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escapex_kitMint escapex_kitInit 2 (2 * escapex_kitUnitCostWei)).isSome = true := by decide
example : escapex_kitMint { escapex_kitInit with locked := 2 } 1 escapex_kitUnitCostWei = none := by decide
example : escapex_kitAcceptOwner escapex_kitInit 0 = none := by decide
end LeanVerify
