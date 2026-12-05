import LeanVerify.Correctness
namespace LeanVerify
def compact_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compact_kitMint compact_kitInit 2 (2 * compact_kitUnitCostWei)).isSome = true := by decide
example : compact_kitMint { compact_kitInit with locked := 2 } 1 compact_kitUnitCostWei = none := by decide
example : compact_kitAcceptOwner compact_kitInit 0 = none := by decide
end LeanVerify
