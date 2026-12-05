-- Grounded in escapex-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escapex_kitUnitCostWei : Nat := 100000
def escapex_kitMaxCap : Nat := 10000
def escapex_kitDecimals : Nat := 18
inductive EscapexKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
