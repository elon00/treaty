-- Grounded in treaty (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def treatyUnitCostWei : Nat := 1
def treatyMaxCap : Nat := 10000
def treatyDecimals : Nat := 9
inductive TreatyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
