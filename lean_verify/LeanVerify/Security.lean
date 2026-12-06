import LeanVerify.Invariants
namespace LeanVerify
theorem wheeler_delayed_choice_box_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wheeler_delayed_choice_boxMint st amt val = none := by
  simp [wheeler_delayed_choice_boxMint, hLock]

theorem wheeler_delayed_choice_box_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wheeler_delayed_choice_boxUnitCostWei) : wheeler_delayed_choice_boxMint st amt val = none := by
  unfold wheeler_delayed_choice_boxMint
  simp [Nat.not_le_of_lt hUnder]

theorem wheeler_delayed_choice_box_zero_owner_rejected (st : ContractState) :
    wheeler_delayed_choice_boxAcceptOwner st 0 = none := by
  simp [wheeler_delayed_choice_boxAcceptOwner]
end LeanVerify
