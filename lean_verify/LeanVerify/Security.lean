import LeanVerify.Invariants
namespace LeanVerify
theorem treaty_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : treatyMint st amt val = none := by
  simp [treatyMint, hLock]

theorem treaty_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * treatyUnitCostWei) : treatyMint st amt val = none := by
  unfold treatyMint
  simp [Nat.not_le_of_lt hUnder]

theorem treaty_zero_owner_rejected (st : ContractState) :
    treatyAcceptOwner st 0 = none := by
  simp [treatyAcceptOwner]
end LeanVerify
