import LeanVerify.Invariants
namespace LeanVerify
theorem phantom_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : phantomMint st amt val = none := by
  simp [phantomMint, hLock]

theorem phantom_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * phantomUnitCostWei) : phantomMint st amt val = none := by
  unfold phantomMint
  simp [Nat.not_le_of_lt hUnder]

theorem phantom_zero_owner_rejected (st : ContractState) :
    phantomAcceptOwner st 0 = none := by
  simp [phantomAcceptOwner]
end LeanVerify
