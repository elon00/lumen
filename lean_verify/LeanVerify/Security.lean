import LeanVerify.Invariants
namespace LeanVerify
theorem lumen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lumenMint st amt val = none := by
  simp [lumenMint, hLock]

theorem lumen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lumenUnitCostWei) : lumenMint st amt val = none := by
  unfold lumenMint
  simp [Nat.not_le_of_lt hUnder]

theorem lumen_zero_owner_rejected (st : ContractState) :
    lumenAcceptOwner st 0 = none := by
  simp [lumenAcceptOwner]
end LeanVerify
