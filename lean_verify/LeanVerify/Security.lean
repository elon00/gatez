import LeanVerify.Invariants
namespace LeanVerify
theorem gatez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gatezMint st amt val = none := by
  simp [gatezMint, hLock]

theorem gatez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gatezUnitCostWei) : gatezMint st amt val = none := by
  unfold gatezMint
  simp [Nat.not_le_of_lt hUnder]

theorem gatez_zero_owner_rejected (st : ContractState) :
    gatezAcceptOwner st 0 = none := by
  simp [gatezAcceptOwner]
end LeanVerify
