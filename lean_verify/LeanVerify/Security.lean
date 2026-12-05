import LeanVerify.Invariants
namespace LeanVerify
theorem escapex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escapex_kitMint st amt val = none := by
  simp [escapex_kitMint, hLock]

theorem escapex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escapex_kitUnitCostWei) : escapex_kitMint st amt val = none := by
  unfold escapex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem escapex_kit_zero_owner_rejected (st : ContractState) :
    escapex_kitAcceptOwner st 0 = none := by
  simp [escapex_kitAcceptOwner]
end LeanVerify
