-- Grounded in crane-balanced-leverage (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crane_balanced_leverageUnitCostWei : Nat := 100000
def crane_balanced_leverageMaxCap : Nat := 10000
def crane_balanced_leverageDecimals : Nat := 18
inductive CraneBalancedLeverageErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
