-- Grounded in wheeler-delayed-choice-box (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wheeler_delayed_choice_boxUnitCostWei : Nat := 100000
def wheeler_delayed_choice_boxMaxCap : Nat := 10000
def wheeler_delayed_choice_boxDecimals : Nat := 18
inductive WheelerDelayedChoiceBoxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
