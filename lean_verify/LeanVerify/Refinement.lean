import LeanVerify.Correctness
namespace LeanVerify
def wheeler_delayed_choice_boxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wheeler_delayed_choice_boxMint wheeler_delayed_choice_boxInit 2 (2 * wheeler_delayed_choice_boxUnitCostWei)).isSome = true := by decide
example : wheeler_delayed_choice_boxMint { wheeler_delayed_choice_boxInit with locked := 2 } 1 wheeler_delayed_choice_boxUnitCostWei = none := by decide
example : wheeler_delayed_choice_boxAcceptOwner wheeler_delayed_choice_boxInit 0 = none := by decide
end LeanVerify
