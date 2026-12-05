-- Grounded in compact-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compact_kitUnitCostWei : Nat := 100000
def compact_kitMaxCap : Nat := 10000
def compact_kitDecimals : Nat := 18
inductive CompactKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
