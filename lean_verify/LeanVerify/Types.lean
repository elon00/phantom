-- Grounded in phantom (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def phantomUnitCostWei : Nat := 1
def phantomMaxCap : Nat := 10000
def phantomDecimals : Nat := 9
inductive PhantomErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
