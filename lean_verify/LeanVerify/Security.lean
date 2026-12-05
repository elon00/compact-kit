import LeanVerify.Invariants
namespace LeanVerify
theorem compact_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compact_kitMint st amt val = none := by
  simp [compact_kitMint, hLock]

theorem compact_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compact_kitUnitCostWei) : compact_kitMint st amt val = none := by
  unfold compact_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem compact_kit_zero_owner_rejected (st : ContractState) :
    compact_kitAcceptOwner st 0 = none := by
  simp [compact_kitAcceptOwner]
end LeanVerify
