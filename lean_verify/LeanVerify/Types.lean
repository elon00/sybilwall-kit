-- Grounded in sybilwall-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sybilwall_kitUnitCostWei : Nat := 100000
def sybilwall_kitMaxCap : Nat := 10000
def sybilwall_kitDecimals : Nat := 18
inductive SybilwallKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
