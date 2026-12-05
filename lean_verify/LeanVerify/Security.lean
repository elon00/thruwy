import LeanVerify.Invariants
namespace LeanVerify
theorem thruwy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thruwyMint st amt val = none := by
  simp [thruwyMint, hLock]

theorem thruwy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thruwyUnitCostWei) : thruwyMint st amt val = none := by
  unfold thruwyMint
  simp [Nat.not_le_of_lt hUnder]

theorem thruwy_zero_owner_rejected (st : ContractState) :
    thruwyAcceptOwner st 0 = none := by
  simp [thruwyAcceptOwner]
end LeanVerify
