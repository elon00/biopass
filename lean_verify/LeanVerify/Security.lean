import LeanVerify.Invariants
namespace LeanVerify
theorem biopass_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : biopassMint st amt val = none := by
  simp [biopassMint, hLock]

theorem biopass_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * biopassUnitCostWei) : biopassMint st amt val = none := by
  unfold biopassMint
  simp [Nat.not_le_of_lt hUnder]

theorem biopass_zero_owner_rejected (st : ContractState) :
    biopassAcceptOwner st 0 = none := by
  simp [biopassAcceptOwner]
end LeanVerify
