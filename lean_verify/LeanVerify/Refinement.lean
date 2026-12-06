import LeanVerify.Correctness
namespace LeanVerify
def sybilwall_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sybilwall_kitMint sybilwall_kitInit 2 (2 * sybilwall_kitUnitCostWei)).isSome = true := by decide
example : sybilwall_kitMint { sybilwall_kitInit with locked := 2 } 1 sybilwall_kitUnitCostWei = none := by decide
example : sybilwall_kitAcceptOwner sybilwall_kitInit 0 = none := by decide
end LeanVerify
