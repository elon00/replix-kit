import LeanVerify.Invariants
namespace LeanVerify
theorem replix_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : replix_kitMint st amt val = none := by
  simp [replix_kitMint, hLock]

theorem replix_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * replix_kitUnitCostWei) : replix_kitMint st amt val = none := by
  unfold replix_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem replix_kit_zero_owner_rejected (st : ContractState) :
    replix_kitAcceptOwner st 0 = none := by
  simp [replix_kitAcceptOwner]
end LeanVerify
