import LeanVerify.Invariants
namespace LeanVerify
theorem carol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : carolMint st amt val = none := by
  simp [carolMint, hLock]

theorem carol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * carolUnitCostWei) : carolMint st amt val = none := by
  unfold carolMint
  simp [Nat.not_le_of_lt hUnder]

theorem carol_zero_owner_rejected (st : ContractState) :
    carolAcceptOwner st 0 = none := by
  simp [carolAcceptOwner]
end LeanVerify
