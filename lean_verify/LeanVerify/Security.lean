import LeanVerify.Invariants
namespace LeanVerify
theorem sybilwall_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sybilwall_kitMint st amt val = none := by
  simp [sybilwall_kitMint, hLock]

theorem sybilwall_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sybilwall_kitUnitCostWei) : sybilwall_kitMint st amt val = none := by
  unfold sybilwall_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem sybilwall_kit_zero_owner_rejected (st : ContractState) :
    sybilwall_kitAcceptOwner st 0 = none := by
  simp [sybilwall_kitAcceptOwner]
end LeanVerify
